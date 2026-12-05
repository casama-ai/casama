#include "my_application.h"

#include <cstring>
#include <flutter_linux/flutter_linux.h>
#include <gio/gio.h>
#ifdef GDK_WINDOWING_X11
#include <gdk/gdkx.h>
#endif
#ifdef CASAMA_APP_BROWSER
#include <dlfcn.h>
#include <limits.h>
#include <unistd.h>
#include <string>
#endif

#include "flutter/generated_plugin_registrant.h"

#ifdef CASAMA_APP_BROWSER
typedef gboolean (*CasamaAppBrowserAttachFn)(GtkWindow*, GtkOverlay*, FlView*, FlBinaryMessenger*);
typedef void (*CasamaAppBrowserVoidFn)(void);

struct LinuxAppBrowserLoader {
  void* handle = nullptr;
  CasamaAppBrowserAttachFn attach = nullptr;
  CasamaAppBrowserVoidFn window_hidden = nullptr;
  CasamaAppBrowserVoidFn detach = nullptr;
  FlMethodChannel* fallback_channel = nullptr;
};

static void fallback_app_browser_call(FlMethodChannel*,
                                      FlMethodCall* call,
                                      gpointer) {
  const char* method = fl_method_call_get_name(call);
  if (std::strcmp(method, "supported") == 0) {
    g_autoptr(FlValue) out = fl_value_new_map();
    fl_value_set_string_take(out, "supported", fl_value_new_bool(FALSE));
    fl_value_set_string_take(out, "reason", fl_value_new_string("needs_webkitgtk"));
    fl_value_set_string_take(out, "realTaps", fl_value_new_bool(FALSE));
    fl_method_call_respond_success(call, out, nullptr);
  } else if (std::strcmp(method, "dispose") == 0 ||
             std::strcmp(method, "setOverlayBounds") == 0) {
    g_autoptr(FlValue) v = fl_value_new_null();
    fl_method_call_respond_success(call, v, nullptr);
  } else {
    fl_method_call_respond_error(call, "unsupported", "needs_webkitgtk",
                                 nullptr, nullptr);
  }
}

static void attach_linux_app_browser(LinuxAppBrowserLoader* loader,
                                     GtkWindow* window,
                                     GtkOverlay* overlay,
                                     FlView* view) {
  FlEngine* engine = fl_view_get_engine(view);
  FlBinaryMessenger* messenger = fl_engine_get_binary_messenger(engine);
  if (!messenger) return;

  // Try RPATH first, then explicit `<exe_dir>/lib/libcasama_app_browser.so`.
  loader->handle = dlopen("libcasama_app_browser.so", RTLD_NOW | RTLD_LOCAL);
  if (!loader->handle) {
    char buf[PATH_MAX];
    ssize_t len = readlink("/proc/self/exe", buf, sizeof(buf) - 1);
    if (len > 0) {
      buf[len] = '\0';
      gchar* dir = g_path_get_dirname(buf);
      if (dir) {
        std::string full = std::string(dir) + "/lib/libcasama_app_browser.so";
        loader->handle = dlopen(full.c_str(), RTLD_NOW | RTLD_LOCAL);
        g_free(dir);
      }
    }
  }
  if (loader->handle) {
    loader->attach = reinterpret_cast<CasamaAppBrowserAttachFn>(
        dlsym(loader->handle, "casama_app_browser_attach"));
    loader->window_hidden = reinterpret_cast<CasamaAppBrowserVoidFn>(
        dlsym(loader->handle, "casama_app_browser_window_hidden"));
    loader->detach = reinterpret_cast<CasamaAppBrowserVoidFn>(
        dlsym(loader->handle, "casama_app_browser_detach"));
    if (loader->attach && loader->attach(window, overlay, view, messenger)) {
      return;
    }
    dlclose(loader->handle);
    loader->handle = nullptr;
    loader->attach = nullptr;
    loader->window_hidden = nullptr;
    loader->detach = nullptr;
  }

  // WebKitGTK 4.1 (>= 2.40) not installed: report `needs_webkitgtk` cleanly.
  g_autoptr(FlStandardMethodCodec) codec = fl_standard_method_codec_new();
  loader->fallback_channel = fl_method_channel_new(
      messenger, "casama/app_browser", FL_METHOD_CODEC(codec));
  fl_method_channel_set_method_call_handler(
      loader->fallback_channel, fallback_app_browser_call, nullptr, nullptr);
}

static void detach_linux_app_browser(LinuxAppBrowserLoader* loader) {
  if (loader->detach) loader->detach();
  loader->attach = nullptr;
  loader->window_hidden = nullptr;
  loader->detach = nullptr;
  if (loader->handle) {
    dlclose(loader->handle);
    loader->handle = nullptr;
  }
  if (loader->fallback_channel) {
    fl_method_channel_set_method_call_handler(
        loader->fallback_channel, nullptr, nullptr, nullptr);
    g_clear_object(&loader->fallback_channel);
  }
}
#endif

// Checks whether the session D-Bus has a StatusNotifierWatcher with an active
// StatusNotifierHost (e.g. KDE Plasma, GNOME AppIndicator, XFCE, Waybar).
// Returns FALSE on desktops without a tray host (stock GNOME, Xvfb, minimal WMs)
// so Casama never hides its window with no way to bring it back.
static gboolean has_status_notifier_host() {
  GDBusConnection* conn = g_bus_get_sync(G_BUS_TYPE_SESSION, nullptr, nullptr);
  if (!conn) return FALSE;

  static const char* const kWatchers[] = {
      "org.kde.StatusNotifierWatcher",
      "com.canonical.StatusNotifierWatcher",
      nullptr,
  };
  gboolean found = FALSE;
  for (int i = 0; kWatchers[i] && !found; ++i) {
    GVariant* owner_reply = g_dbus_connection_call_sync(
        conn, "org.freedesktop.DBus", "/org/freedesktop/DBus",
        "org.freedesktop.DBus", "NameHasOwner",
        g_variant_new("(s)", kWatchers[i]), G_VARIANT_TYPE("(b)"),
        G_DBUS_CALL_FLAGS_NONE, 500, nullptr, nullptr);
    if (!owner_reply) continue;
    gboolean has_owner = FALSE;
    g_variant_get(owner_reply, "(b)", &has_owner);
    g_variant_unref(owner_reply);
    if (!has_owner) continue;

    GVariant* prop_reply = g_dbus_connection_call_sync(
        conn, kWatchers[i], "/StatusNotifierWatcher",
        "org.freedesktop.DBus.Properties", "Get",
        g_variant_new("(ss)", kWatchers[i], "IsStatusNotifierHostRegistered"),
        G_VARIANT_TYPE("(v)"), G_DBUS_CALL_FLAGS_NONE, 500, nullptr, nullptr);
    if (prop_reply) {
      g_autoptr(GVariant) boxed = nullptr;
      g_variant_get(prop_reply, "(v)", &boxed);
      g_variant_unref(prop_reply);
      if (boxed && g_variant_is_of_type(boxed, G_VARIANT_TYPE_BOOLEAN)) {
        found = g_variant_get_boolean(boxed);
      } else {
        found = TRUE;
      }
    } else {
      // Watcher is owned on the bus but does not expose the property; assume a host.
      found = TRUE;
    }
  }
  g_object_unref(conn);
  return found;
}

struct _MyApplication {
  GtkApplication parent_instance;
  char** dart_entrypoint_arguments;
  GtkWindow* window;
  FlMethodChannel* window_channel;
  FlMethodChannel* linux_window_channel;
  gboolean allow_close;
  gboolean window_visible;
#ifdef CASAMA_APP_BROWSER
  LinuxAppBrowserLoader app_browser;
#endif
};

G_DEFINE_TYPE(MyApplication, my_application, GTK_TYPE_APPLICATION)

static void report_window_visibility(MyApplication* self, gboolean visible) {
  self->window_visible = visible;
  if (self->window_channel) {
    g_autoptr(FlValue) arg = fl_value_new_bool(visible);
    fl_method_channel_invoke_method(self->window_channel, "visibility", arg,
                                    nullptr, nullptr, nullptr);
  }
}

static void on_window_channel_call(FlMethodChannel*,
                                   FlMethodCall* call,
                                   gpointer user_data) {
  MyApplication* self = MY_APPLICATION(user_data);
  const char* method = fl_method_call_get_name(call);
  if (std::strcmp(method, "visible") == 0) {
    g_autoptr(FlValue) out = fl_value_new_bool(self->window_visible);
    fl_method_call_respond_success(call, out, nullptr);
  } else {
    fl_method_call_respond_not_implemented(call, nullptr);
  }
}

static void on_linux_window_call(FlMethodChannel*,
                                 FlMethodCall* call,
                                 gpointer user_data) {
  MyApplication* self = MY_APPLICATION(user_data);
  const char* method = fl_method_call_get_name(call);
  if (std::strcmp(method, "hasTrayHost") == 0) {
    g_autoptr(FlValue) out = fl_value_new_bool(has_status_notifier_host());
    fl_method_call_respond_success(call, out, nullptr);
  } else if (std::strcmp(method, "hideWindow") == 0) {
#ifdef CASAMA_APP_BROWSER
    if (self->app_browser.window_hidden) self->app_browser.window_hidden();
#endif
    if (self->window) {
      gtk_widget_hide(GTK_WIDGET(self->window));
    }
    report_window_visibility(self, FALSE);
    g_autoptr(FlValue) out = fl_value_new_null();
    fl_method_call_respond_success(call, out, nullptr);
  } else if (std::strcmp(method, "showWindow") == 0) {
    if (self->window) {
      gtk_widget_show(GTK_WIDGET(self->window));
      gtk_window_present(self->window);
    }
    report_window_visibility(self, TRUE);
    g_autoptr(FlValue) out = fl_value_new_null();
    fl_method_call_respond_success(call, out, nullptr);
  } else if (std::strcmp(method, "allowCloseAndQuit") == 0) {
    self->allow_close = TRUE;
    if (self->window) {
      gtk_window_close(self->window);
    } else {
      g_application_quit(G_APPLICATION(self));
    }
    g_autoptr(FlValue) out = fl_value_new_null();
    fl_method_call_respond_success(call, out, nullptr);
  } else {
    fl_method_call_respond_not_implemented(call, nullptr);
  }
}

static void on_close_requested_response(GObject* object,
                                        GAsyncResult* result,
                                        gpointer user_data) {
  MyApplication* self = MY_APPLICATION(user_data);
  g_autoptr(GError) error = nullptr;
  g_autoptr(FlMethodResponse) response = fl_method_channel_invoke_method_finish(
      FL_METHOD_CHANNEL(object), result, &error);
  gboolean handled = FALSE;
  if (error == nullptr && response != nullptr &&
      FL_IS_METHOD_SUCCESS_RESPONSE(response)) {
    FlValue* val = fl_method_success_response_get_result(
        FL_METHOD_SUCCESS_RESPONSE(response));
    handled = (val != nullptr && fl_value_get_type(val) == FL_VALUE_TYPE_BOOL &&
               fl_value_get_bool(val));
  }
  if (!handled && !self->allow_close) {
    self->allow_close = TRUE;
    if (self->window) {
      gtk_window_close(self->window);
    } else {
      g_application_quit(G_APPLICATION(self));
    }
  }
  g_object_unref(self);
}

static gboolean on_window_delete_event(GtkWidget*, GdkEvent*, gpointer data) {
  MyApplication* self = MY_APPLICATION(data);
  if (self->allow_close) {
#ifdef CASAMA_APP_BROWSER
    if (self->app_browser.window_hidden) self->app_browser.window_hidden();
#endif
    return FALSE;
  }
  if (self->linux_window_channel) {
    g_autoptr(FlValue) args = fl_value_new_map();
    fl_value_set_string_take(args, "hasTrayHost",
                             fl_value_new_bool(has_status_notifier_host()));
    fl_method_channel_invoke_method(self->linux_window_channel,
                                    "closeRequested", args, nullptr,
                                    on_close_requested_response,
                                    g_object_ref(self));
    return TRUE;
  }
#ifdef CASAMA_APP_BROWSER
  if (self->app_browser.window_hidden) self->app_browser.window_hidden();
#endif
  return FALSE;
}

static gboolean on_window_unmap_event(GtkWidget*, GdkEvent*, gpointer data) {
  MyApplication* self = MY_APPLICATION(data);
#ifdef CASAMA_APP_BROWSER
  if (self->app_browser.window_hidden) self->app_browser.window_hidden();
#endif
  report_window_visibility(self, FALSE);
  return FALSE;
}

static gboolean on_window_map_event(GtkWidget*, GdkEvent*, gpointer data) {
  MyApplication* self = MY_APPLICATION(data);
  report_window_visibility(self, TRUE);
  return FALSE;
}

static void on_window_destroy(GtkWidget*, gpointer data) {
  MyApplication* self = MY_APPLICATION(data);
  self->window = nullptr;
}

// Called when first Flutter frame received.
static void first_frame_cb(MyApplication* self, FlView* view) {
  gtk_widget_show(gtk_widget_get_toplevel(GTK_WIDGET(view)));
}

// Implements GApplication::activate.
static void my_application_activate(GApplication* application) {
  MyApplication* self = MY_APPLICATION(application);

  // One Casama per session: opening it again, or a casama:// link, brings this window forward
  // (the link reaches Dart through app_links) instead of starting a second copy with its own
  // tray icon, shortcut and connection to this computer.
  GList* windows = gtk_application_get_windows(GTK_APPLICATION(application));
  if (windows) {
    gtk_widget_show(GTK_WIDGET(windows->data));
    gtk_window_present(GTK_WINDOW(windows->data));
    report_window_visibility(self, TRUE);
    return;
  }

  GtkWindow* window =
      GTK_WINDOW(gtk_application_window_new(GTK_APPLICATION(application)));
  self->window = window;
  self->allow_close = FALSE;
  self->window_visible = TRUE;

  // Use a header bar when running in GNOME as this is the common style used
  // by applications and is the setup most users will be using (e.g. Ubuntu
  // desktop).
  // If running on X and not using GNOME then just use a traditional title bar
  // in case the window manager does more exotic layout, e.g. tiling.
  // If running on Wayland assume the header bar will work (may need changing
  // if future cases occur).
  gboolean use_header_bar = TRUE;
#ifdef GDK_WINDOWING_X11
  GdkScreen* screen = gtk_window_get_screen(window);
  if (GDK_IS_X11_SCREEN(screen)) {
    const gchar* wm_name = gdk_x11_screen_get_window_manager_name(screen);
    if (g_strcmp0(wm_name, "GNOME Shell") != 0) {
      use_header_bar = FALSE;
    }
  }
#endif
  if (use_header_bar) {
    GtkHeaderBar* header_bar = GTK_HEADER_BAR(gtk_header_bar_new());
    gtk_widget_show(GTK_WIDGET(header_bar));
    gtk_header_bar_set_title(header_bar, "Casama");
    gtk_header_bar_set_show_close_button(header_bar, TRUE);
    gtk_window_set_titlebar(window, GTK_WIDGET(header_bar));
  } else {
    gtk_window_set_title(window, "Casama");
  }

  gtk_window_set_default_size(window, 1280, 800);

  g_autoptr(FlDartProject) project = fl_dart_project_new();
  fl_dart_project_set_dart_entrypoint_arguments(
      project, self->dart_entrypoint_arguments);

  FlView* view = fl_view_new(project);
  GdkRGBA background_color;
  // Background defaults to black, override it here if necessary, e.g. #00000000
  // for transparent.
  gdk_rgba_parse(&background_color, "#000000");
  fl_view_set_background_color(view, &background_color);
  gtk_widget_show(GTK_WIDGET(view));
#ifdef CASAMA_APP_BROWSER
  GtkWidget* overlay = gtk_overlay_new();
  gtk_container_add(GTK_CONTAINER(overlay), GTK_WIDGET(view));
  gtk_widget_show(overlay);
  gtk_container_add(GTK_CONTAINER(window), overlay);
#else
  gtk_container_add(GTK_CONTAINER(window), GTK_WIDGET(view));
#endif

  // Show the window when Flutter renders.
  // Requires the view to be realized so we can start rendering.
  g_signal_connect_swapped(view, "first-frame", G_CALLBACK(first_frame_cb),
                           self);
  gtk_widget_realize(GTK_WIDGET(view));

  fl_register_plugins(FL_PLUGIN_REGISTRY(view));

  FlEngine* engine = fl_view_get_engine(view);
  FlBinaryMessenger* messenger = fl_engine_get_binary_messenger(engine);
  if (messenger) {
    g_autoptr(FlStandardMethodCodec) codec = fl_standard_method_codec_new();
    self->window_channel = fl_method_channel_new(messenger, "casama/window",
                                                 FL_METHOD_CODEC(codec));
    fl_method_channel_set_method_call_handler(
        self->window_channel, on_window_channel_call, self, nullptr);

    self->linux_window_channel = fl_method_channel_new(
        messenger, "casama/linux_window", FL_METHOD_CODEC(codec));
    fl_method_channel_set_method_call_handler(
        self->linux_window_channel, on_linux_window_call, self, nullptr);
  }

#ifdef CASAMA_APP_BROWSER
  attach_linux_app_browser(&self->app_browser, window, GTK_OVERLAY(overlay),
                           view);
#endif
  g_signal_connect(window, "delete-event", G_CALLBACK(on_window_delete_event),
                   self);
  g_signal_connect(window, "unmap-event", G_CALLBACK(on_window_unmap_event),
                   self);
  g_signal_connect(window, "map-event", G_CALLBACK(on_window_map_event), self);
  g_signal_connect(window, "destroy", G_CALLBACK(on_window_destroy), self);

  gtk_widget_grab_focus(GTK_WIDGET(view));
}

// Implements GApplication::local_command_line.
static gboolean my_application_local_command_line(GApplication* application,
                                                  gchar*** arguments,
                                                  int* exit_status) {
  MyApplication* self = MY_APPLICATION(application);
  // Strip out the first argument as it is the binary name.
  self->dart_entrypoint_arguments = g_strdupv(*arguments + 1);

  g_autoptr(GError) error = nullptr;
  if (!g_application_register(application, nullptr, &error)) {
    g_warning("Failed to register: %s", error->message);
    *exit_status = 1;
    return TRUE;
  }

  g_application_activate(application);
  *exit_status = 0;

  // FALSE: the arguments go on to the first copy (the "command-line" signal app_links reads).
  return FALSE;
}

// Handles app.quit (Ctrl+Q): closes the main window so Flutter's exit lifecycle runs and frees
// the tray icon cleanly before the process exits.
static void on_quit_action(GSimpleAction*, GVariant*, gpointer user_data) {
  MyApplication* self = MY_APPLICATION(user_data);
  self->allow_close = TRUE;
  GApplication* application = G_APPLICATION(self);
  GList* windows = gtk_application_get_windows(GTK_APPLICATION(application));
  if (windows) {
    gtk_window_close(GTK_WINDOW(windows->data));
  } else {
    g_application_quit(application);
  }
}

// Implements GApplication::startup.
static void my_application_startup(GApplication* application) {
  G_APPLICATION_CLASS(my_application_parent_class)->startup(application);

  g_autoptr(GSimpleAction) quit_action = g_simple_action_new("quit", nullptr);
  g_signal_connect(quit_action, "activate", G_CALLBACK(on_quit_action),
                   application);
  g_action_map_add_action(G_ACTION_MAP(application), G_ACTION(quit_action));
  const gchar* quit_accels[] = {"<Primary>q", nullptr};
  gtk_application_set_accels_for_action(GTK_APPLICATION(application),
                                        "app.quit", quit_accels);
}

// Implements GApplication::shutdown.
static void my_application_shutdown(GApplication* application) {
  MyApplication* self = MY_APPLICATION(application);
  if (self->window_channel) {
    fl_method_channel_set_method_call_handler(self->window_channel, nullptr,
                                              nullptr, nullptr);
    g_clear_object(&self->window_channel);
  }
  if (self->linux_window_channel) {
    fl_method_channel_set_method_call_handler(self->linux_window_channel,
                                              nullptr, nullptr, nullptr);
    g_clear_object(&self->linux_window_channel);
  }
  self->window = nullptr;
#ifdef CASAMA_APP_BROWSER
  detach_linux_app_browser(&self->app_browser);
#endif

  G_APPLICATION_CLASS(my_application_parent_class)->shutdown(application);
}

// Implements GObject::dispose.
static void my_application_dispose(GObject* object) {
  MyApplication* self = MY_APPLICATION(object);
  g_clear_pointer(&self->dart_entrypoint_arguments, g_strfreev);
  G_OBJECT_CLASS(my_application_parent_class)->dispose(object);
}

static void my_application_class_init(MyApplicationClass* klass) {
  G_APPLICATION_CLASS(klass)->activate = my_application_activate;
  G_APPLICATION_CLASS(klass)->local_command_line =
      my_application_local_command_line;
  G_APPLICATION_CLASS(klass)->startup = my_application_startup;
  G_APPLICATION_CLASS(klass)->shutdown = my_application_shutdown;
  G_OBJECT_CLASS(klass)->dispose = my_application_dispose;
}

static void my_application_init(MyApplication* self) {}

MyApplication* my_application_new() {
  // Set the program name to the application ID, which helps various systems
  // like GTK and desktop environments map this running application to its
  // corresponding .desktop file. This ensures better integration by allowing
  // the application to be recognized beyond its binary name.
  g_set_prgname(APPLICATION_ID);

  GApplicationFlags flags = static_cast<GApplicationFlags>(
      G_APPLICATION_HANDLES_COMMAND_LINE | G_APPLICATION_HANDLES_OPEN);
  // Strict snap confinement blocks owning a session D-Bus name without a
  // store-approved dbus slot declaration; run non-unique inside a snap (D-643).
  if (g_getenv("SNAP") != nullptr) {
    flags = static_cast<GApplicationFlags>(flags | G_APPLICATION_NON_UNIQUE);
  }

  return MY_APPLICATION(g_object_new(my_application_get_type(),
                                     "application-id", APPLICATION_ID, "flags",
                                     flags, nullptr));
}

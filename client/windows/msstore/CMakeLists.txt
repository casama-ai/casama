# Microsoft Store updates from inside the app (D8, docs/UPDATE-PROMPTS-PLAN.md): the `casama/msstore`
# channel on Windows' own Store API (StoreContext, C++/WinRT). A static library linked into the
# runner in every build (client/windows/CMakeLists.txt); outside an MSIX it answers "not_packaged".
cmake_minimum_required(VERSION 3.14)
project(casama_msstore LANGUAGES CXX)

add_library(casama_msstore STATIC
  "msstore.cpp"
)

# Not apply_standard_settings: that sets _HAS_EXCEPTIONS=0, and C++/WinRT reports every error by
# throwing winrt::hresult_error. Otherwise the same settings, as the biometric_signature plugin does.
# The C++/WinRT headers come with the Windows SDK (on the compiler's include path); under C++17
# they include <experimental/coroutine>, which needs /await (nothing here uses co_await; the
# deprecation of that header is silenced in client/windows/CMakeLists.txt).
target_compile_features(casama_msstore PRIVATE cxx_std_17)
target_compile_options(casama_msstore PRIVATE /W4 /WX /wd"4100" /EHsc /await)
target_compile_definitions(casama_msstore PRIVATE NOMINMAX "$<$<CONFIG:Debug>:_DEBUG>")

target_include_directories(casama_msstore PUBLIC "${CMAKE_CURRENT_SOURCE_DIR}")

target_link_libraries(casama_msstore PRIVATE
  flutter
  flutter_wrapper_app
  windowsapp
)

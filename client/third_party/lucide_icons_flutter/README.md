# lucide_icons_flutter (base font only)

`lib/lucide_icons.dart` and `assets/lucide.ttf` copied unchanged from lucide_icons_flutter 4.0.5 on
pub.dev, with `lib/src/tree_shaking.dart` (imported by `lucide_icons.dart`) trimmed to the base
`Lucide` font's entry. The `Lucide100` to `Lucide600` weight fonts and their classes are left out: the app uses
only `LucideIcons`, and Flutter bundles every font a package declares, used or not.

To upgrade: copy those files from the new version (and LICENSE), drop the weight fonts' lines from
`lib/src/tree_shaking.dart`, bump the version in
pubspec.yaml and the constraint in client/pubspec.yaml.

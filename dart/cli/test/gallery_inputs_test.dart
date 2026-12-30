import 'package:casama_cli/src/commands_gallery.dart' show fillGalleryInputs;
import 'package:test/test.dart';

void main() {
  group('fillGalleryInputs', () {
    test('replaces a plain placeholder with the input default', () {
      expect(
        fillGalleryInputs('You help {{name}} stay organised.', [
          {'key': 'name', 'type': 'text', 'default': 'Ada'},
        ]),
        'You help Ada stay organised.',
      );
    });

    test('allows spaces inside the braces', () {
      expect(
        fillGalleryInputs('Hello, {{ name }}!', [
          {'key': 'name', 'type': 'text', 'default': 'Ada'},
        ]),
        'Hello, Ada!',
      );
    });

    test('fills hour and minute from a time input default', () {
      expect(
        fillGalleryInputs('hour={{at.hour}} minute={{at.minute}}', [
          {'key': 'at', 'type': 'time', 'default': '9:05'},
        ]),
        'hour=9 minute=5',
      );
    });

    test('leaves placeholders with no matching input unchanged', () {
      expect(
        fillGalleryInputs('Hello, {{name}} from {{place}}.', [
          {'key': 'name', 'type': 'text', 'default': 'Ada'},
        ]),
        'Hello, Ada from {{place}}.',
      );
    });

    test('ignores inputs without a string default', () {
      expect(
        fillGalleryInputs('Hello, {{name}}.', [
          {'key': 'name', 'type': 'text'},
          {'key': 'other', 'type': 'text', 'default': 42},
        ]),
        'Hello, {{name}}.',
      );
    });
  });
}

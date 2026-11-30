// Persona search (NF20): a starter bot is found by the name its bot gets, not only its job.
import 'package:flutter_test/flutter_test.dart';
import 'package:casama_sdk/casama_sdk.dart';
import 'package:casama/features/bots/template_picker.dart';

Template _habitCoach() => Template(
  id: 'habit-coach',
  name: 'Habit coach',
  botName: 'Pia',
  description: 'Keeps you on track with small daily habits.',
  autonomy: TemplateAutonomyEnum.askRisky,
  skills: const [],
  routines: const [],
  category: TemplateCategoryEnum.life,
);

void main() {
  test('the bot\'s own name finds its starter bot', () {
    expect(personaMatchesSearch(_habitCoach(), 'Pia'), isTrue);
    expect(personaMatchesSearch(_habitCoach(), 'pia'), isTrue);
    expect(personaMatchesSearch(_habitCoach(), 'PÍA'), isTrue);
  });

  test('the job and every typed word still count', () {
    expect(personaMatchesSearch(_habitCoach(), 'habit'), isTrue);
    expect(personaMatchesSearch(_habitCoach(), 'pia habit'), isTrue);
    expect(personaMatchesSearch(_habitCoach(), 'pia writer'), isFalse);
    expect(personaMatchesSearch(_habitCoach(), ''), isTrue);
  });
}

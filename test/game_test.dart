import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_akvaryum_dengesi/oyun_akvaryum_dengesi.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(akvaryumDengesiConfig.title.length, 33);
    expect(akvaryumDengesiConfig.tagline.length, 33);
    for (final s in akvaryumDengesiConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(akvaryumDengesiConfig.gameId, akvaryumDengesiId);
    expect(akvaryumDengesiRules.gameId, akvaryumDengesiId);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(akvaryumDengesiRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: akvaryumDengesiId, optionalMechanics: akvaryumDengesiRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(akvaryumDengesiRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}

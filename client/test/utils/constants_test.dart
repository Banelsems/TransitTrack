import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:transittrack_client/utils/constants.dart';

void main() {
  group('HiveBoxes', () {
    test('contient les noms de boxes attendus', () {
      expect(HiveBoxes.trackCache, 'track_cache');
      expect(HiveBoxes.trackRecent, 'track_recent');
      expect(HiveBoxes.prefs, 'prefs');
      expect(HiveBoxes.pushSubs, 'push_subs');
    });
  });

  group('PrefKeys', () {
    test('contient les clés de préférences attendues', () {
      expect(PrefKeys.onboardingDone, 'onboarding_done');
    });
  });

  group('AppColors', () {
    test('primary est la bonne couleur', () {
      expect(AppColors.primary, const Color(0xFF2563EB));
    });

    test('secondary est la bonne couleur', () {
      expect(AppColors.secondary, const Color(0xFF10B981));
    });

    test('error est la bonne couleur', () {
      expect(AppColors.error, const Color(0xFFEF4444));
    });

    test('warning est la bonne couleur', () {
      expect(AppColors.warning, const Color(0xFFF59E0B));
    });
  });
}

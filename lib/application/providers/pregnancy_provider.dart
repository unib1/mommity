import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../config/constants/app_constants.dart';
import '../../data/datasources/local_storage.dart';
import '../../domain/entities/pregnancy.dart';

class PregnancyNotifier extends Notifier<Pregnancy?> {
  @override
  Pregnancy? build() {
    final j = LocalStorage.pregnancyJson;
    if (j == null || j.isEmpty) return null;
    try {
      return Pregnancy.fromJson(jsonDecode(j) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<void> save(Pregnancy p) async {
    await LocalStorage.setPregnancyJson(jsonEncode(p.toJson()));
    state = p;
  }

  void clear() {
    LocalStorage.setPregnancyJson(null);
    state = null;
  }
}

final pregnancyProvider =
    NotifierProvider<PregnancyNotifier, Pregnancy?>(PregnancyNotifier.new);

/// Build Pregnancy from form data, computing EDD, currentWeek, currentDay, trimester from LMP.
Pregnancy pregnancyFromForm({
  required String userId,
  required int numberOfPregnancies,
  required int termDeliveries,
  required int pretermDeliveries,
  required int miscarriages,
  required int stillBirths,
  required int childrenLiving,
  required DateTime lastMenstrualPeriod,
  required bool ancStarted,
  DateTime? lastAncCheckup,
  DateTime? nextAncBooking,
}) {
  final edd = lastMenstrualPeriod.add(const Duration(days: 280));
  final now = DateTime.now();
  final diff = now.difference(lastMenstrualPeriod).inDays;
  int weeks = 0;
  int days = 0;
  if (diff >= 0) {
    weeks = diff ~/ 7;
    days = diff % 7;
  }
  String trimester = 'First';
  if (weeks > AppConstants.trimester2End) trimester = 'Third';
  else if (weeks > AppConstants.trimester1End) trimester = 'Second';

  return Pregnancy(
    userId: userId,
    numberOfPregnancies: numberOfPregnancies,
    termDeliveries: termDeliveries,
    pretermDeliveries: pretermDeliveries,
    miscarriages: miscarriages,
    stillBirths: stillBirths,
    childrenLiving: childrenLiving,
    lastMenstrualPeriod: lastMenstrualPeriod,
    expectedDeliveryDate: edd,
    ancStarted: ancStarted,
    lastAncCheckup: lastAncCheckup,
    nextAncBooking: nextAncBooking,
    currentWeek: weeks,
    currentDay: days,
    trimester: trimester,
  );
}

/// Sample pregnancy for guest mode: LMP ~24 weeks ago.
Pregnancy get samplePregnancy {
  final lmp = DateTime.now().subtract(const Duration(days: 24 * 7 + 3));
  final edd = lmp.add(const Duration(days: 280));
  final now = DateTime.now();
  final diff = now.difference(lmp).inDays;
  final weeks = diff ~/ 7;
  final days = diff % 7;
  String trimester = 'First';
  if (weeks >= AppConstants.trimester2End) trimester = 'Third';
  else if (weeks > AppConstants.trimester1End) trimester = 'Second';

  return Pregnancy(
    userId: 'guest',
    numberOfPregnancies: 1,
    termDeliveries: 0,
    pretermDeliveries: 0,
    miscarriages: 0,
    stillBirths: 0,
    childrenLiving: 0,
    lastMenstrualPeriod: lmp,
    expectedDeliveryDate: edd,
    ancStarted: true,
    lastAncCheckup: now.subtract(const Duration(days: 14)),
    nextAncBooking: now.add(const Duration(days: 14)),
    currentWeek: weeks,
    currentDay: days,
    trimester: trimester,
  );
}

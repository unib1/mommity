import 'package:equatable/equatable.dart';

class Pregnancy extends Equatable {
  final String? id;
  final String userId;
  final int numberOfPregnancies;
  final int termDeliveries;
  final int pretermDeliveries;
  final int miscarriages;
  final int stillBirths;
  final int childrenLiving;
  final DateTime lastMenstrualPeriod;
  final DateTime expectedDeliveryDate;
  final bool ancStarted;
  final DateTime? lastAncCheckup;
  final DateTime? nextAncBooking;
  final int currentWeek;
  final int currentDay;
  final String trimester;
  final DateTime? createdAt;

  const Pregnancy({
    this.id,
    required this.userId,
    required this.numberOfPregnancies,
    required this.termDeliveries,
    required this.pretermDeliveries,
    required this.miscarriages,
    required this.stillBirths,
    required this.childrenLiving,
    required this.lastMenstrualPeriod,
    required this.expectedDeliveryDate,
    required this.ancStarted,
    this.lastAncCheckup,
    this.nextAncBooking,
    required this.currentWeek,
    required this.currentDay,
    required this.trimester,
    this.createdAt,
  });

  Pregnancy copyWith({
    String? id,
    String? userId,
    int? numberOfPregnancies,
    int? termDeliveries,
    int? pretermDeliveries,
    int? miscarriages,
    int? stillBirths,
    int? childrenLiving,
    DateTime? lastMenstrualPeriod,
    DateTime? expectedDeliveryDate,
    bool? ancStarted,
    DateTime? lastAncCheckup,
    DateTime? nextAncBooking,
    int? currentWeek,
    int? currentDay,
    String? trimester,
    DateTime? createdAt,
  }) {
    return Pregnancy(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      numberOfPregnancies: numberOfPregnancies ?? this.numberOfPregnancies,
      termDeliveries: termDeliveries ?? this.termDeliveries,
      pretermDeliveries: pretermDeliveries ?? this.pretermDeliveries,
      miscarriages: miscarriages ?? this.miscarriages,
      stillBirths: stillBirths ?? this.stillBirths,
      childrenLiving: childrenLiving ?? this.childrenLiving,
      lastMenstrualPeriod: lastMenstrualPeriod ?? this.lastMenstrualPeriod,
      expectedDeliveryDate: expectedDeliveryDate ?? this.expectedDeliveryDate,
      ancStarted: ancStarted ?? this.ancStarted,
      lastAncCheckup: lastAncCheckup ?? this.lastAncCheckup,
      nextAncBooking: nextAncBooking ?? this.nextAncBooking,
      currentWeek: currentWeek ?? this.currentWeek,
      currentDay: currentDay ?? this.currentDay,
      trimester: trimester ?? this.trimester,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'numberOfPregnancies': numberOfPregnancies,
      'termDeliveries': termDeliveries,
      'pretermDeliveries': pretermDeliveries,
      'miscarriages': miscarriages,
      'stillBirths': stillBirths,
      'childrenLiving': childrenLiving,
      'lastMenstrualPeriod': lastMenstrualPeriod.toIso8601String(),
      'expectedDeliveryDate': expectedDeliveryDate.toIso8601String(),
      'ancStarted': ancStarted,
      'lastAncCheckup': lastAncCheckup?.toIso8601String(),
      'nextAncBooking': nextAncBooking?.toIso8601String(),
      'currentWeek': currentWeek,
      'currentDay': currentDay,
      'trimester': trimester,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  factory Pregnancy.fromJson(Map<String, dynamic> json) {
    return Pregnancy(
      id: json['id'],
      userId: json['userId'] ?? '',
      numberOfPregnancies: json['numberOfPregnancies'] ?? 1,
      termDeliveries: json['termDeliveries'] ?? 0,
      pretermDeliveries: json['pretermDeliveries'] ?? 0,
      miscarriages: json['miscarriages'] ?? 0,
      stillBirths: json['stillBirths'] ?? 0,
      childrenLiving: json['childrenLiving'] ?? 0,
      lastMenstrualPeriod: DateTime.parse(json['lastMenstrualPeriod']),
      expectedDeliveryDate: DateTime.parse(json['expectedDeliveryDate']),
      ancStarted: json['ancStarted'] ?? false,
      lastAncCheckup: json['lastAncCheckup'] != null 
          ? DateTime.parse(json['lastAncCheckup']) 
          : null,
      nextAncBooking: json['nextAncBooking'] != null 
          ? DateTime.parse(json['nextAncBooking']) 
          : null,
      currentWeek: json['currentWeek'] ?? 0,
      currentDay: json['currentDay'] ?? 0,
      trimester: json['trimester'] ?? 'First',
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt']) 
          : null,
    );
  }

  @override
  List<Object?> get props => [
        id,
        userId,
        numberOfPregnancies,
        termDeliveries,
        pretermDeliveries,
        miscarriages,
        stillBirths,
        childrenLiving,
        lastMenstrualPeriod,
        expectedDeliveryDate,
        ancStarted,
        lastAncCheckup,
        nextAncBooking,
        currentWeek,
        currentDay,
        trimester,
        createdAt,
      ];
}

class Profile {
  const Profile({
    required this.displayName,
    required this.expectedFinishTime,
    required this.holidayMode,
    required this.holidayRegion,
    required this.weatherProvince,
    required this.weatherCity,
    required this.idleThresholdSeconds,
  });

  final String displayName;
  final String expectedFinishTime;
  final String holidayMode;
  final String holidayRegion;
  final String weatherProvince;
  final String? weatherCity;
  final int idleThresholdSeconds;

  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      displayName: json['displayName'] as String? ?? '',
      expectedFinishTime: json['expectedFinishTime'] as String? ?? '22:00',
      holidayMode: json['holidayMode'] as String? ?? 'SOFT',
      holidayRegion: json['holidayRegion'] as String? ?? 'MO',
      weatherProvince: json['weatherProvince'] as String? ?? 'MACAU',
      weatherCity: json['weatherCity'] as String?,
      idleThresholdSeconds: json['idleThresholdSeconds'] as int? ?? 90,
    );
  }

  Map<String, dynamic> toUpdateJson() {
    return {
      'displayName': displayName,
      'expectedFinishTime': expectedFinishTime,
      'holidayMode': holidayMode,
      'holidayRegion': holidayRegion,
      'weatherProvince': weatherProvince,
      'weatherCity': weatherCity,
      'idleThresholdSeconds': idleThresholdSeconds,
    };
  }

  Profile copyWith({
    String? displayName,
    String? expectedFinishTime,
    String? weatherProvince,
    String? weatherCity,
  }) {
    return Profile(
      displayName: displayName ?? this.displayName,
      expectedFinishTime: expectedFinishTime ?? this.expectedFinishTime,
      holidayMode: holidayMode,
      holidayRegion: holidayRegion,
      weatherProvince: weatherProvince ?? this.weatherProvince,
      weatherCity: weatherCity ?? this.weatherCity,
      idleThresholdSeconds: idleThresholdSeconds,
    );
  }
}

class WeatherCity {
  const WeatherCity({
    required this.provinceCode,
    required this.provinceName,
    required this.cityCode,
    required this.cityName,
  });

  final String provinceCode;
  final String provinceName;
  final String cityCode;
  final String cityName;

  factory WeatherCity.fromJson(Map<String, dynamic> json) {
    return WeatherCity(
      provinceCode: json['provinceCode'] as String,
      provinceName: json['provinceName'] as String,
      cityCode: json['cityCode'] as String,
      cityName: json['cityName'] as String,
    );
  }
}

class WeatherDay {
  const WeatherDay({
    required this.condition,
    required this.tempMax,
    required this.precipitationProbability,
  });

  final String condition;
  final double? tempMax;
  final double? precipitationProbability;

  factory WeatherDay.fromJson(Map<String, dynamic> json) {
    return WeatherDay(
      condition: json['condition'] as String? ?? '未知天气',
      tempMax: (json['tempMax'] as num?)?.toDouble(),
      precipitationProbability:
          (json['precipitationProbability'] as num?)?.toDouble(),
    );
  }
}

class WeatherSnapshot {
  const WeatherSnapshot({
    required this.city,
    required this.available,
    this.today,
  });

  final String city;
  final bool available;
  final WeatherDay? today;
}

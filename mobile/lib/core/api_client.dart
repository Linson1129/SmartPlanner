import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/create_event_input.dart';
import '../models/delete_result.dart';
import '../models/nlp_draft.dart';
import '../models/profile.dart';
import '../models/weather_city.dart';
import '../models/schedule_event.dart';
import 'app_config.dart';

class ApiException implements Exception {
  const ApiException(this.message);

  final String message;

  @override
  String toString() => message;
}

class ApiClient {
  ApiClient({
    http.Client? client,
    this.baseUrl = AppConfig.apiBaseUrl,
  }) : _client = client ?? http.Client();

  final http.Client _client;
  final String baseUrl;

  Future<List<ScheduleEvent>> eventsForDay(DateTime day) {
    final start = DateTime(day.year, day.month, day.day);
    return eventsForRange(start, start.add(const Duration(days: 1)));
  }

  Future<List<ScheduleEvent>> eventsForRange(
    DateTime from,
    DateTime to,
  ) async {
    final uri = Uri.parse('$baseUrl/api/events').replace(
      queryParameters: {
        'from': _apiDate(from),
        'to': _apiDate(to),
      },
    );

    try {
      final response =
          await _client.get(uri).timeout(const Duration(seconds: 8));
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw ApiException('服务返回 ${response.statusCode}');
      }
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! List) {
        throw const ApiException('事件数据格式不正确');
      }
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(ScheduleEvent.fromJson)
          .toList();
    } on ApiException {
      rethrow;
    } catch (_) {
      throw const ApiException('无法连接 SmartPlanner 服务');
    }
  }

  Future<ScheduleEvent> createEvent(CreateEventInput input) async {
    final uri = Uri.parse('$baseUrl/api/events');
    try {
      final response = await _client
          .post(
            uri,
            headers: const {'Content-Type': 'application/json'},
            body: jsonEncode(input.toJson()),
          )
          .timeout(const Duration(seconds: 8));
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw ApiException('服务返回 ${response.statusCode}');
      }
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! Map<String, dynamic>) {
        throw const ApiException('事件数据格式不正确');
      }
      final event = decoded['event'];
      if (event is! Map<String, dynamic>) {
        throw const ApiException('事件数据格式不正确');
      }
      return ScheduleEvent.fromJson(event);
    } on ApiException {
      rethrow;
    } catch (_) {
      throw const ApiException('无法创建事件');
    }
  }

  Future<ScheduleEvent> updateEvent(int id, CreateEventInput input) async {
    final uri = Uri.parse('$baseUrl/api/events/$id');
    try {
      final response = await _client
          .put(
            uri,
            headers: const {'Content-Type': 'application/json'},
            body: jsonEncode(input.toJson()),
          )
          .timeout(const Duration(seconds: 8));
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw ApiException('服务返回 ${response.statusCode}');
      }
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! Map<String, dynamic>) {
        throw const ApiException('事件数据格式不正确');
      }
      final event = decoded['event'];
      if (event is! Map<String, dynamic>) {
        throw const ApiException('事件数据格式不正确');
      }
      return ScheduleEvent.fromJson(event);
    } on ApiException {
      rethrow;
    } catch (_) {
      throw const ApiException('无法更新事件');
    }
  }

  Future<ScheduleEvent> completeEvent(int id) async {
    final uri = Uri.parse('$baseUrl/api/events/$id/complete');
    try {
      final response =
          await _client.patch(uri).timeout(const Duration(seconds: 8));
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw ApiException('服务返回 ${response.statusCode}');
      }
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! Map<String, dynamic>) {
        throw const ApiException('事件数据格式不正确');
      }
      return ScheduleEvent.fromJson(decoded);
    } on ApiException {
      rethrow;
    } catch (_) {
      throw const ApiException('无法完成事件');
    }
  }

  Future<DeleteResult> deleteEvent(int id) async {
    final uri = Uri.parse('$baseUrl/api/events/$id');
    try {
      final response =
          await _client.delete(uri).timeout(const Duration(seconds: 8));
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw ApiException('服务返回 ${response.statusCode}');
      }
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! Map<String, dynamic>) {
        throw const ApiException('删除结果格式不正确');
      }
      return DeleteResult.fromJson(decoded);
    } on ApiException {
      rethrow;
    } catch (_) {
      throw const ApiException('无法删除事件');
    }
  }

  Future<NlpDraft> parseSentence(String text) async {
    final uri = Uri.parse('$baseUrl/api/nlp/parse');
    try {
      final response = await _client
          .post(
            uri,
            headers: const {'Content-Type': 'application/json'},
            body: jsonEncode({'text': text}),
          )
          .timeout(const Duration(seconds: 8));
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw ApiException('服务返回 ${response.statusCode}');
      }
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! Map<String, dynamic>) {
        throw const ApiException('解析结果格式不正确');
      }
      return NlpDraft.fromJson(decoded);
    } on ApiException {
      rethrow;
    } catch (_) {
      throw const ApiException('无法解析这句话');
    }
  }

  Future<Profile> fetchProfile() async {
    final uri = Uri.parse('$baseUrl/api/profile');
    try {
      final response =
          await _client.get(uri).timeout(const Duration(seconds: 8));
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw ApiException('服务返回 ${response.statusCode}');
      }
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! Map<String, dynamic>) {
        throw const ApiException('用户设置格式不正确');
      }
      return Profile.fromJson(decoded);
    } on ApiException {
      rethrow;
    } catch (_) {
      throw const ApiException('无法读取用户设置');
    }
  }

  Future<Profile> updateProfile(Profile profile) async {
    final uri = Uri.parse('$baseUrl/api/profile');
    try {
      final response = await _client
          .put(
            uri,
            headers: const {'Content-Type': 'application/json'},
            body: jsonEncode(profile.toUpdateJson()),
          )
          .timeout(const Duration(seconds: 8));
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw ApiException('服务返回 ${response.statusCode}');
      }
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! Map<String, dynamic>) {
        throw const ApiException('用户设置格式不正确');
      }
      return Profile.fromJson(decoded);
    } on ApiException {
      rethrow;
    } catch (_) {
      throw const ApiException('无法保存用户设置');
    }
  }

  Future<List<WeatherCity>> fetchWeatherCities() async {
    final uri = Uri.parse('$baseUrl/api/weather/cities');
    try {
      final response =
          await _client.get(uri).timeout(const Duration(seconds: 8));
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw ApiException('服务返回 ${response.statusCode}');
      }
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! List) {
        throw const ApiException('城市数据格式不正确');
      }
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(WeatherCity.fromJson)
          .toList();
    } on ApiException {
      rethrow;
    } catch (_) {
      throw const ApiException('无法读取城市列表');
    }
  }

  Future<WeatherSnapshot?> fetchWeather(
    DateTime day,
    String province,
    String? city,
  ) async {
    final date = _apiDate(day);
    final uri = Uri.parse('$baseUrl/api/weather').replace(
      queryParameters: {
        'from': date,
        'to': date,
        'province': province,
        if (city != null && city.isNotEmpty) 'city': city,
      },
    );
    try {
      final response =
          await _client.get(uri).timeout(const Duration(seconds: 8));
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw ApiException('服务返回 ${response.statusCode}');
      }
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! Map<String, dynamic>) {
        throw const ApiException('天气数据格式不正确');
      }
      final days = decoded['days'];
      WeatherDay? today;
      if (days is List &&
          days.isNotEmpty &&
          days.first is Map<String, dynamic>) {
        today = WeatherDay.fromJson(days.first as Map<String, dynamic>);
      }
      return WeatherSnapshot(
        city: decoded['city'] as String? ?? '',
        available: decoded['available'] as bool? ?? false,
        today: today,
      );
    } on ApiException {
      rethrow;
    } catch (_) {
      throw const ApiException('无法读取天气');
    }
  }

  void close() {
    _client.close();
  }

  String _apiDate(DateTime value) {
    String two(int number) => number.toString().padLeft(2, '0');
    return '${value.year}-${two(value.month)}-${two(value.day)}T00:00:00';
  }
}

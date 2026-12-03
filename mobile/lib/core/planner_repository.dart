import '../models/create_event_input.dart';
import '../models/delete_result.dart';
import '../models/nlp_draft.dart';
import '../models/profile.dart';
import '../models/weather_city.dart';
import '../models/schedule_event.dart';
import 'api_client.dart';

abstract class PlannerRepository {
  Future<List<ScheduleEvent>> eventsForDay(DateTime day);

  Future<List<ScheduleEvent>> eventsForRange(DateTime from, DateTime to);

  Future<ScheduleEvent> createEvent(CreateEventInput input);

  Future<ScheduleEvent> updateEvent(int id, CreateEventInput input);

  Future<ScheduleEvent> completeEvent(int id);

  Future<DeleteResult> deleteEvent(int id);

  Future<NlpDraft> parseSentence(String text);

  Future<Profile> fetchProfile();

  Future<Profile> updateProfile(Profile profile);

  Future<List<WeatherCity>> fetchWeatherCities();

  Future<WeatherSnapshot?> fetchWeather(
      DateTime day, String province, String? city);
}

class ApiPlannerRepository implements PlannerRepository {
  ApiPlannerRepository(this._client);

  final ApiClient _client;

  @override
  Future<List<ScheduleEvent>> eventsForDay(DateTime day) {
    return _client.eventsForDay(day);
  }

  @override
  Future<List<ScheduleEvent>> eventsForRange(DateTime from, DateTime to) {
    return _client.eventsForRange(from, to);
  }

  @override
  Future<ScheduleEvent> createEvent(CreateEventInput input) {
    return _client.createEvent(input);
  }

  @override
  Future<ScheduleEvent> updateEvent(int id, CreateEventInput input) {
    return _client.updateEvent(id, input);
  }

  @override
  Future<ScheduleEvent> completeEvent(int id) {
    return _client.completeEvent(id);
  }

  @override
  Future<DeleteResult> deleteEvent(int id) {
    return _client.deleteEvent(id);
  }

  @override
  Future<NlpDraft> parseSentence(String text) {
    return _client.parseSentence(text);
  }

  @override
  Future<Profile> fetchProfile() {
    return _client.fetchProfile();
  }

  @override
  Future<Profile> updateProfile(Profile profile) {
    return _client.updateProfile(profile);
  }

  @override
  Future<List<WeatherCity>> fetchWeatherCities() {
    return _client.fetchWeatherCities();
  }

  @override
  Future<WeatherSnapshot?> fetchWeather(
    DateTime day,
    String province,
    String? city,
  ) {
    return _client.fetchWeather(day, province, city);
  }
}

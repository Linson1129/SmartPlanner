import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartplanner_mobile/app.dart';
import 'package:smartplanner_mobile/core/planner_repository.dart';
import 'package:smartplanner_mobile/models/create_event_input.dart';
import 'package:smartplanner_mobile/models/delete_result.dart';
import 'package:smartplanner_mobile/models/nlp_draft.dart';
import 'package:smartplanner_mobile/models/profile.dart';
import 'package:smartplanner_mobile/models/schedule_event.dart';
import 'package:smartplanner_mobile/models/weather_city.dart';

class ScreenshotRepository implements PlannerRepository {
  late final List<ScheduleEvent> _events;
  late final Profile profile;

  ScreenshotRepository() {
    final today = DateTime.now();
    _events = [
      ScheduleEvent(
        id: 1,
        title: '团队同步',
        type: 'IMPORTANT',
        priority: 'HIGH',
        status: 'PLANNED',
        startAt: DateTime(today.year, today.month, today.day, 10),
        endAt: DateTime(today.year, today.month, today.day, 11),
        location: '会议室',
      ),
      ScheduleEvent(
        id: 2,
        title: '深度工作 · 需求分析',
        type: 'NORMAL',
        priority: 'HIGH',
        status: 'PLANNED',
        startAt: DateTime(today.year, today.month, today.day, 14),
        endAt: DateTime(today.year, today.month, today.day, 15, 30),
        location: '图书馆',
      ),
      ScheduleEvent(
        id: 3,
        title: '午后散步',
        type: 'CASUAL',
        priority: 'LOW',
        status: 'PLANNED',
        startAt: DateTime(today.year, today.month, today.day, 16),
        endAt: DateTime(today.year, today.month, today.day, 16, 30),
      ),
    ];
    profile = const Profile(
      displayName: 'JinHeng',
      expectedFinishTime: '22:00',
      holidayMode: 'SOFT',
      holidayRegion: 'MO',
      weatherProvince: 'GUANGDONG',
      weatherCity: '440100',
      idleThresholdSeconds: 90,
    );
  }

  @override
  Future<List<ScheduleEvent>> eventsForDay(DateTime day) async => _events;

  @override
  Future<List<ScheduleEvent>> eventsForRange(DateTime from, DateTime to) async {
    return _events.where((event) => !event.startAt.isBefore(from) && event.startAt.isBefore(to)).toList();
  }

  @override
  Future<ScheduleEvent> createEvent(CreateEventInput input) async {
    return ScheduleEvent(
      id: 9,
      title: input.title,
      type: input.type,
      priority: input.priority,
      status: 'PLANNED',
      startAt: input.startAt,
      endAt: input.endAt,
      location: input.location,
    );
  }

  @override
  Future<ScheduleEvent> updateEvent(int id, CreateEventInput input) async => _events.first;

  @override
  Future<ScheduleEvent> completeEvent(int id) async => _events.first;

  @override
  Future<DeleteResult> deleteEvent(int id) async => DeleteResult(id: id, detachedChildren: 0);

  @override
  Future<NlpDraft> parseSentence(String text) async {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return NlpDraft(
      title: '和团队同步需求',
      startAt: DateTime(tomorrow.year, tomorrow.month, tomorrow.day, 15),
      endAt: DateTime(tomorrow.year, tomorrow.month, tomorrow.day, 16),
      type: 'NORMAL',
      priority: 'HIGH',
      location: '会议室',
      notes: text,
    );
  }

  @override
  Future<Profile> fetchProfile() async => profile;

  @override
  Future<Profile> updateProfile(Profile profile) async {
    this.profile = profile;
    return profile;
  }

  @override
  Future<List<WeatherCity>> fetchWeatherCities() async => const [
    WeatherCity(provinceCode: 'GUANGDONG', provinceName: '广东', cityCode: '440100', cityName: '广州'),
    WeatherCity(provinceCode: 'GUANGDONG', provinceName: '广东', cityCode: '440300', cityName: '深圳'),
    WeatherCity(provinceCode: 'BEIJING', provinceName: '北京', cityCode: '110100', cityName: '北京'),
  ];

  @override
  Future<WeatherSnapshot?> fetchWeather(DateTime day, String province, String? city) async {
    return const WeatherSnapshot(
      city: '广州',
      available: true,
      today: WeatherDay(condition: '多云', tempMax: 25, precipitationProbability: 2),
    );
  }
}

Future<void> _loadFont(String family, String path) async {
  final data = await File(path).readAsBytes();
  final loader = FontLoader(family)
    ..addFont(Future.value(ByteData.view(data.buffer)));
  await loader.load();
}

Future<void> capture(WidgetTester tester, String name) async {
  FocusManager.instance.primaryFocus?.unfocus();
  await tester.pump(const Duration(milliseconds: 100));
  await expectLater(find.byType(MaterialApp), matchesGoldenFile('goldens/$name'));
}

void main() {
  testWidgets('capture mobile screens', (tester) async {
    await tester.runAsync(() async {
      await _loadFont('Roboto', '/System/Library/Fonts/Supplemental/Arial Unicode.ttf');
      await _loadFont('MaterialIcons', '/Users/macbook/flutter/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf');
    });
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(SmartPlannerApp(repository: ScreenshotRepository()));
    await tester.pumpAndSettle();
    await tester.runAsync(() async {
      await precacheImage(
        const AssetImage('assets/images/sp_mark.png'),
        tester.element(find.byType(MaterialApp)),
      );
    });
    await tester.pumpAndSettle();

    await capture(tester, '01-today.png');

    await tester.tap(find.byTooltip('新建事件'));
    await tester.pumpAndSettle();
    await capture(tester, '02-create-event.png');
    await tester.tap(find.byTooltip('关闭'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('团队同步'));
    await tester.pumpAndSettle();
    await capture(tester, '03-event-detail.png');
    await tester.tap(find.byTooltip('关闭'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('一句话添加'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, '明天下午3点和团队同步需求');
    await tester.tap(find.text('解析'));
    await tester.pumpAndSettle();
    await capture(tester, '04-quick-add.png');
    await tester.tap(find.byTooltip('关闭'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('设置').last);
    await tester.pumpAndSettle();
    await capture(tester, '05-settings.png');

    await tester.tap(find.text('周视图').last);
    await tester.pumpAndSettle();
    await capture(tester, '06-week.png');
  });
}

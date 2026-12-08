import 'package:flutter/material.dart';

import '../../core/planner_repository.dart';
import '../../models/schedule_event.dart';
import '../../models/weather_city.dart';
import '../create/event_form_sheet.dart';
import '../quick_add/quick_add_sheet.dart';
import '../detail/event_detail_sheet.dart';

class TodayPage extends StatefulWidget {
  const TodayPage({required this.repository, super.key});

  final PlannerRepository repository;

  @override
  State<TodayPage> createState() => _TodayPageState();
}

class _TodayPageState extends State<TodayPage> {
  late Future<List<ScheduleEvent>> _events;
  late Future<WeatherSnapshot?> _weather;

  @override
  void initState() {
    super.initState();
    _events = widget.repository.eventsForDay(DateTime.now());
    _weather = _loadWeather();
  }

  Future<WeatherSnapshot?> _loadWeather() async {
    final profile = await widget.repository.fetchProfile();
    return widget.repository.fetchWeather(
      DateTime.now(),
      profile.weatherProvince,
      profile.weatherCity,
    );
  }

  Future<void> _reload() async {
    final next = widget.repository.eventsForDay(DateTime.now());
    final weather = _loadWeather();
    setState(() {
      _events = next;
      _weather = weather;
    });
    await next;
  }

  Future<void> _openCreate() async {
    final created = await showModalBottomSheet<ScheduleEvent>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: false,
      builder: (context) => EventFormSheet(repository: widget.repository),
    );
    if (created != null) {
      await _reload();
    }
  }

  Future<void> _openQuickAdd() async {
    final created = await showModalBottomSheet<ScheduleEvent>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => QuickAddSheet(repository: widget.repository),
    );
    if (created != null) {
      await _reload();
    }
  }

  Future<void> _openDetail(ScheduleEvent event) async {
    final changed = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => EventDetailSheet(
        repository: widget.repository,
        event: event,
      ),
    );
    if (changed == true) {
      await _reload();
    }
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openCreate,
        tooltip: '新建事件',
        icon: const Icon(Icons.add_rounded),
        label: const Text('新建事件'),
      ),
      appBar: AppBar(
        leadingWidth: 52,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Image.asset(
            'assets/images/sp_mark.png',
            width: 30,
            height: 30,
            filterQuality: FilterQuality.high,
          ),
        ),
        title: const Text('SmartPlanner'),
        centerTitle: false,
        actions: [
          IconButton(
            tooltip: '一句话添加',
            onPressed: _openQuickAdd,
            icon: const Icon(Icons.auto_awesome_outlined),
          ),
          IconButton(
            tooltip: '刷新',
            onPressed: () => _reload(),
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _reload,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 96),
          children: [
            Text(
              '${today.month} 月 ${today.day} 日',
              style: const TextStyle(
                color: Color(0xFF6D7168),
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              '今天',
              style: TextStyle(
                color: Color(0xFF1C211D),
                fontSize: 32,
                fontWeight: FontWeight.w700,
                height: 1.1,
              ),
            ),
            const SizedBox(height: 12),
            FutureBuilder<WeatherSnapshot?>(
              future: _weather,
              builder: (context, snapshot) {
                final weather = snapshot.data;
                final day = weather?.today;
                if (weather == null || !weather.available || day == null) {
                  return const SizedBox.shrink();
                }
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.cloud_outlined,
                        size: 16,
                        color: Color(0xFF6D7168),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        weather.city,
                        style: const TextStyle(
                          color: Color(0xFF6D7168),
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        day.condition,
                        style: const TextStyle(
                          color: Color(0xFF1C211D),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (day.tempMax != null) ...[
                        const SizedBox(width: 6),
                        Text(
                          '${day.tempMax!.round()}°',
                          style: const TextStyle(
                            color: Color(0xFF1C211D),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                      if ((day.precipitationProbability ?? 0) > 0) ...[
                        const SizedBox(width: 6),
                        Text(
                          '降水 ${day.precipitationProbability!.round()}%',
                          style: const TextStyle(
                            color: Color(0xFF6D7168),
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 8),
            FutureBuilder<List<ScheduleEvent>>(
              future: _events,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Padding(
                    padding: EdgeInsets.only(top: 48),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                if (snapshot.hasError) {
                  return _ErrorState(
                    message: snapshot.error.toString(),
                    onRetry: _reload,
                  );
                }
                final events = snapshot.data ?? const <ScheduleEvent>[];
                if (events.isEmpty) {
                  return const _EmptyState();
                }
                return Column(
                  children: [
                    for (final event in events) ...[
                      _EventCard(
                        event: event,
                        onTap: () => _openDetail(event),
                      ),
                      const SizedBox(height: 10),
                    ],
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _EventCard extends StatelessWidget {
  const _EventCard({required this.event, required this.onTap});

  final ScheduleEvent event;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = _eventColor(event.type);
    return Material(
      color: Color(0xFFFCFAF4),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFDDD7C9)),
          ),
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 11),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 4,
                height: 42,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event.title,
                      style: const TextStyle(
                        color: Color(0xFF1C211D),
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _timeRange(event),
                      style: const TextStyle(
                        color: Color(0xFF6D7168),
                        fontSize: 12,
                      ),
                    ),
                    if (event.location != null &&
                        event.location!.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        event.location!,
                        style: const TextStyle(
                          color: Color(0xFF969A90),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _timeRange(ScheduleEvent event) {
    final start = _time(event.startAt);
    final end = event.endAt == null ? '进行中' : _time(event.endAt!);
    return '$start - $end';
  }

  String _time(DateTime value) {
    String two(int number) => number.toString().padLeft(2, '0');
    return '${two(value.hour)}:${two(value.minute)}';
  }

  Color _eventColor(String type) {
    switch (type) {
      case 'IMPORTANT':
        return const Color(0xFFB44A2E);
      case 'CASUAL':
        return const Color(0xFF9B6B22);
      case 'CONTAINER':
        return const Color(0xFF3E6476);
      case 'GOAL':
        return const Color(0xFF6F4C62);
      default:
        return const Color(0xFF36594A);
    }
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.symmetric(vertical: 44, horizontal: 20),
      decoration: BoxDecoration(
        color: Color(0xFFFCFAF4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFDDD7C9)),
      ),
      child: const Column(
        children: [
          Icon(Icons.event_available_rounded,
              size: 28, color: Color(0xFF6D7168)),
          SizedBox(height: 10),
          Text(
            '今天还没有安排',
            style: TextStyle(
              color: Color(0xFF1C211D),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.message, required this.onRetry});

  final String message;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Color(0xFFFCFAF4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFDDD7C9)),
      ),
      child: Column(
        children: [
          const Icon(Icons.cloud_off_rounded,
              size: 28, color: Color(0xFF6D7168)),
          const SizedBox(height: 10),
          const Text(
            '暂时无法读取日程',
            style: TextStyle(
              color: Color(0xFF1C211D),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Color(0xFF6D7168), fontSize: 12),
          ),
          const SizedBox(height: 12),
          OutlinedButton(onPressed: onRetry, child: const Text('重试')),
        ],
      ),
    );
  }
}

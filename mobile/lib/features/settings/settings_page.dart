import 'package:flutter/material.dart';

import '../../core/planner_repository.dart';
import '../../models/profile.dart';
import '../../models/weather_city.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({required this.repository, super.key});

  final PlannerRepository repository;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final _nameController = TextEditingController();
  final _finishController = TextEditingController();

  Profile? _profile;
  List<WeatherCity> _cities = const [];
  String _province = 'MACAU';
  String? _city;
  bool _loading = true;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _finishController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final values = await Future.wait([
        widget.repository.fetchProfile(),
        widget.repository.fetchWeatherCities(),
      ]);
      final profile = values[0] as Profile;
      final cities = values[1] as List<WeatherCity>;
      if (!mounted) return;
      setState(() {
        _profile = profile;
        _cities = cities;
        _province = profile.weatherProvince;
        _city = profile.weatherCity;
        _nameController.text = profile.displayName;
        _finishController.text = profile.expectedFinishTime;
        _loading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error.toString();
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('设置'),
        centerTitle: false,
        actions: [
          IconButton(
            tooltip: '刷新',
            onPressed: _loading ? null : _load,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _error!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Color(0xFF6D7168), fontSize: 12),
              ),
              const SizedBox(height: 10),
              OutlinedButton(onPressed: _load, child: const Text('重试')),
            ],
          ),
        ),
      );
    }
    final provinces = <String, String>{};
    for (final city in _cities) {
      provinces.putIfAbsent(city.provinceCode, () => city.provinceName);
    }
    final provinceCities =
        _cities.where((city) => city.provinceCode == _province).toList();
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 30),
      children: [
        const Text(
          '个人设置',
          style: TextStyle(
            color: Color(0xFF1C211D),
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 14),
        TextField(
          controller: _nameController,
          decoration: const InputDecoration(
            labelText: '称呼',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _finishController,
          decoration: const InputDecoration(
            labelText: '预期收工时间',
            hintText: '22:00',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          '天气',
          style: TextStyle(
            color: Color(0xFF1C211D),
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          initialValue: _province,
          decoration: const InputDecoration(
            labelText: '省份',
            border: OutlineInputBorder(),
          ),
          items: provinces.entries
              .map(
                (entry) => DropdownMenuItem(
                  value: entry.key,
                  child: Text(entry.value),
                ),
              )
              .toList(),
          onChanged: (value) {
            if (value == null) return;
            final first = _cities
                .where((city) => city.provinceCode == value)
                .map((city) => city.cityCode)
                .firstOrNull;
            setState(() {
              _province = value;
              _city = first;
            });
          },
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          initialValue: _city,
          decoration: const InputDecoration(
            labelText: '城市',
            border: OutlineInputBorder(),
          ),
          items: [
            const DropdownMenuItem(value: '', child: Text('省会默认')),
            ...provinceCities.map(
              (city) => DropdownMenuItem(
                value: city.cityCode,
                child: Text(city.cityName),
              ),
            ),
          ],
          onChanged: (value) => setState(() => _city = value),
        ),
        const SizedBox(height: 24),
        SizedBox(
          height: 48,
          child: FilledButton(
            onPressed: _saving ? null : _save,
            child: _saving
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('保存设置'),
          ),
        ),
      ],
    );
  }

  Future<void> _save() async {
    final profile = _profile;
    if (profile == null) return;
    final finish = _finishController.text.trim();
    if (finish.isEmpty) {
      _showMessage('请填写预期收工时间');
      return;
    }
    setState(() => _saving = true);
    try {
      final updated = await widget.repository.updateProfile(
        profile.copyWith(
          displayName: _nameController.text.trim(),
          expectedFinishTime: finish,
          weatherProvince: _province,
          weatherCity: _city,
        ),
      );
      if (!mounted) return;
      setState(() {
        _profile = updated;
        _saving = false;
      });
      _showMessage('设置已保存');
    } catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      _showMessage(error.toString());
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}

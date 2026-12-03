import 'package:flutter/material.dart';

import '../../core/planner_repository.dart';
import '../../models/create_event_input.dart';
import '../../models/nlp_draft.dart';

class QuickAddSheet extends StatefulWidget {
  const QuickAddSheet({required this.repository, super.key});

  final PlannerRepository repository;

  @override
  State<QuickAddSheet> createState() => _QuickAddSheetState();
}

class _QuickAddSheetState extends State<QuickAddSheet> {
  final _controller = TextEditingController();
  NlpDraft? _draft;
  bool _parsing = false;
  bool _creating = false;
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 12,
        bottom: MediaQuery.viewInsetsOf(context).bottom + 20,
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE2E8F0),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      '一句话添加',
                      style: TextStyle(
                        color: Color(0xFF111827),
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: '关闭',
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _controller,
                autofocus: true,
                minLines: 3,
                maxLines: 5,
                maxLength: 500,
                decoration: const InputDecoration(
                  hintText: '例如：明天下午3点开会',
                  border: OutlineInputBorder(),
                  counterText: '',
                ),
                onChanged: (_) => setState(() => _draft = null),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: _parsing ? null : _parse,
                      child: _parsing
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text('解析'),
                    ),
                  ),
                ],
              ),
              if (_error != null) ...[
                const SizedBox(height: 10),
                Text(
                  _error!,
                  style: const TextStyle(
                    color: Color(0xFFB91C1C),
                    fontSize: 12,
                  ),
                ),
              ],
              if (_draft != null) ...[
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFFE5E7EB)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _draft!.title,
                        style: const TextStyle(
                          color: Color(0xFF111827),
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        _range(_draft!),
                        style: const TextStyle(
                          color: Color(0xFF64748B),
                          fontSize: 12,
                        ),
                      ),
                      if (_draft!.location != null) ...[
                        const SizedBox(height: 3),
                        Text(
                          _draft!.location!,
                          style: const TextStyle(
                            color: Color(0xFF64748B),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => setState(() => _draft = null),
                      child: const Text('重新输入'),
                    ),
                    const SizedBox(width: 8),
                    FilledButton(
                      onPressed: _creating ? null : _create,
                      child: _creating
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text('直接创建'),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _parse() async {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      setState(() => _error = '先写一句想安排的事');
      return;
    }
    setState(() {
      _parsing = true;
      _error = null;
    });
    try {
      final draft = await widget.repository.parseSentence(text);
      if (!mounted) return;
      setState(() {
        _draft = draft;
        _parsing = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _parsing = false;
        _error = error.toString();
      });
    }
  }

  Future<void> _create() async {
    final draft = _draft;
    if (draft == null) return;
    setState(() {
      _creating = true;
      _error = null;
    });
    try {
      final created = await widget.repository.createEvent(
        CreateEventInput(
          title: draft.title,
          type: draft.type,
          priority: draft.priority,
          startAt: draft.startAt,
          endAt: draft.endAt ?? draft.startAt.add(const Duration(hours: 1)),
          location: draft.location,
          notes: draft.notes,
        ),
      );
      if (!mounted) return;
      Navigator.pop(context, created);
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _creating = false;
        _error = error.toString();
      });
    }
  }

  String _range(NlpDraft draft) {
    String time(DateTime value) {
      String two(int number) => number.toString().padLeft(2, '0');
      return '${two(value.hour)}:${two(value.minute)}';
    }

    final end = draft.endAt == null ? '进行中' : time(draft.endAt!);
    return '${draft.startAt.month}月${draft.startAt.day}日 ${time(draft.startAt)} - $end';
  }
}

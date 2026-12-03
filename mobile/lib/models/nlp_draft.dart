class NlpDraft {
  const NlpDraft({
    required this.title,
    required this.startAt,
    required this.endAt,
    required this.type,
    required this.priority,
    this.location,
    this.notes = '',
  });

  final String title;
  final DateTime startAt;
  final DateTime? endAt;
  final String type;
  final String priority;
  final String? location;
  final String notes;

  factory NlpDraft.fromJson(Map<String, dynamic> json) {
    return NlpDraft(
      title: json['title'] as String? ?? '新安排',
      startAt: DateTime.parse(json['startAt'] as String),
      endAt: json['endAt'] == null
          ? null
          : DateTime.parse(json['endAt'] as String),
      type: json['type'] as String? ?? 'NORMAL',
      priority: json['priority'] as String? ?? 'MEDIUM',
      location: json['location'] as String?,
      notes: json['notes'] as String? ?? '',
    );
  }
}

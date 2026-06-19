class ScanResult {
  final String content;
  final String type;
  final String format;
  final DateTime timestamp;

  ScanResult({
    required this.content,
    required this.type,
    required this.format,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'content': content,
      'type': type,
      'format': format,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory ScanResult.fromMap(Map<String, dynamic> map) {
    return ScanResult(
      content: map['content'] as String,
      type: map['type'] as String,
      format: map['format'] as String,
      timestamp: DateTime.parse(map['timestamp'] as String),
    );
  }
}

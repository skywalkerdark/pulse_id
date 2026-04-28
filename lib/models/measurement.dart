class Measurement {
  final int? id;
  final DateTime dateTime;
  final int bpm;
  final String tag;

  Measurement({
    this.id,
    required this.dateTime,
    required this.bpm,
    required this.tag,
  });

  // Convert a Measurement into a Map. The keys must correspond to the names of the
  // columns in the database.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'dateTime': dateTime.toIso8601String(),
      'bpm': bpm,
      'tag': tag,
    };
  }

  // Convert a Map into a Measurement.
  factory Measurement.fromMap(Map<String, dynamic> map) {
    return Measurement(
      id: map['id'],
      dateTime: DateTime.parse(map['dateTime']),
      bpm: map['bpm'],
      tag: map['tag'],
    );
  }
}

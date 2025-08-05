class JournalEntry {
  final int? id;
  final String date;
  final String note;
  final String quote;
  final String author;

  JournalEntry({
    this.id,
    required this.date,
    required this.note,
    required this.quote,
    required this.author,
  });

  // Journal entry into a Map for SQlite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date,
      'note': note,
      'quote': quote,
      'author': author,
    };
  }

  //Factory to create from DB Map
  factory JournalEntry.fromMap(Map<String, dynamic> map) {
    return JournalEntry(
      id: map['id'],
      date: map['date'],
      note: map['note'],
      quote: map['quote'],
      author: map['author'],
    );
  }
}

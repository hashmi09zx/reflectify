import 'package:flutter/material.dart';
import '../models/journal_entry.dart';

class EntryScreen extends StatelessWidget {
  final JournalEntry entry;
  const EntryScreen({super.key, required this.entry});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Entry: ${entry.date}')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '"${entry.quote}"',
              style: const TextStyle(fontSize: 18, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 8),
            Text(
              '- ${entry.author}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const Divider(height: 32),
            Text(entry.note, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:reflectify/models/journal_entry.dart';
import 'package:reflectify/providers/journal_provider.dart';
import 'entry_screen.dart';

class PastEntriesScreen extends StatelessWidget {
  const PastEntriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final journalProvider = Provider.of<JournalProvider>(context);
    final entries = journalProvider.entries;
    return Scaffold(
      appBar: AppBar(title: const Text('Past Entries')),
      body:
          entries.isEmpty
              ? const Center(child: Text('No entries found.'))
              : ListView.builder(
                itemCount: entries.length,
                itemBuilder: (context, index) {
                  JournalEntry entry = entries[index];
                  return ListTile(
                    title: Text(entry.date),
                    subtitle: Text(
                      entry.note.length > 50
                          ? '${entry.note.substring(0, 50)}...'
                          : entry.note,
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => EntryScreen(entry: entry),
                        ),
                      );
                    },
                  );
                },
              ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:reflectify/models/journal_entry.dart';
import 'package:reflectify/services/db_service.dart';
import 'package:reflectify/services/quote_service.dart';

class JournalProvider extends ChangeNotifier {
  final List<JournalEntry> _entries = [];
  JournalEntry? _todayEntry;
  bool _isLoading = true;

  List<JournalEntry> get entries => _entries;
  JournalEntry? get todayEntry => _todayEntry;
  bool get isLoading => _isLoading;

  final String _todayDate = DateFormat('yyyy-MM-dd').format(DateTime.now());

  Future<void> loadEntries() async {
    _isLoading = true;
    notifyListeners();

    final dbEntries = await DBService.getAllEntries();
    _entries.clear();
    _entries.addAll(dbEntries);

    _todayEntry = _entries.firstWhere(
      (entry) => entry.date == _todayDate,
      orElse:
          () => JournalEntry(date: _todayDate, note: '', quote: '', author: ''),
    );

    // If today’s quote is missing, fetch it
    if (_todayEntry!.quote.isEmpty) {
      final quoteData = await QuoteService.fetchTodayQuote();
      _todayEntry = JournalEntry(
        date: _todayDate,
        note: '',
        quote: quoteData['quote']!,
        author: quoteData['author']!,
      );
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> saveTodayNote(String note) async {
    if (_todayEntry == null) return;

    final entry = JournalEntry(
      id: _todayEntry!.id,
      date: _todayDate,
      note: note,
      quote: _todayEntry!.quote,
      author: _todayEntry!.author,
    );

    if (entry.id == null) {
      await DBService.insertEntry(entry);
    } else {
      await DBService.updateEntry(entry);
    }

    await loadEntries(); // Refresh list
  }
}

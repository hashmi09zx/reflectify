import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:reflectify/providers/journal_provider.dart';
import 'package:reflectify/screens/past_entries_screen.dart';
import 'package:reflectify/providers/theme_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _noteController = TextEditingController();

  @override
  void initState() {
    super.initState();

    // Delay provider call until after build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<JournalProvider>(context, listen: false);
      provider.loadEntries().then((_) {
        if (provider.todayEntry?.note.isNotEmpty == true) {
          _noteController.text = provider.todayEntry!.note;
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final journalProvider = Provider.of<JournalProvider>(context);
    final todayEntry = journalProvider.todayEntry;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reflectify'),
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: () {
              Provider.of<ThemeProvider>(context, listen: false).toggleTheme();
            },
          ),
        ],
      ),
      body:
          journalProvider.isLoading
              ? const Center(child: CircularProgressIndicator())
              : SafeArea(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        //Quote Card
                        Card(
                          elevation: 4,
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              children: [
                                Text(
                                  '"${todayEntry?.quote ?? ''}"',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontStyle: FontStyle.italic,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '- ${todayEntry?.author ?? ''}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Note field
                        TextField(
                          controller: _noteController,
                          maxLines: 5,
                          decoration: InputDecoration(
                            hintText: 'Write your thoughts...',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        //Save button
                        ElevatedButton(
                          onPressed: () async {
                            await journalProvider.saveTodayNote(
                              _noteController.text.trim(),
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Note saved!')),
                            );
                          },
                          child: const Text('Save Note'),
                        ),

                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const PastEntriesScreen(),
                              ),
                            );
                          },
                          child: const Text('View Past Entries'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
    );
  }
}

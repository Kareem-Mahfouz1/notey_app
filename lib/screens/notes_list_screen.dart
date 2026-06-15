import 'package:flutter/material.dart';
import '../models/note.dart';
import '../widgets/loading_indicator.dart';
import '../widgets/empty_state.dart';
import '../widgets/note_card.dart';
import 'add_edit_note_screen.dart';
import 'auth_screen.dart';
import 'note_detail_screen.dart';

class NotesListScreen extends StatefulWidget {
  const NotesListScreen({super.key});

  @override
  State<NotesListScreen> createState() => _NotesListScreenState();
}

class _NotesListScreenState extends State<NotesListScreen> {
  String viewState = "loading"; // "loading", "empty", "loaded"

  // Hardcoded notes for UI display
  final List<Note> _notes = [
    Note(
      id: '1',
      title: 'First Note',
      body: 'This is the body of the first note. It can contain a lot of text.',
      userId: 'user1',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    Note(
      id: '2',
      title: 'Second Note',
      body:
          'This is another note, with a different body. Just for demonstration purposes.',
      userId: 'user1',
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
    ),
    Note(
      id: '3',
      title: 'A very long title for a note to see how it behaves',
      body: 'Short body.',
      userId: 'user1',
      createdAt: DateTime.now().subtract(const Duration(minutes: 30)),
    ),
  ];

  @override
  void initState() {
    super.initState();
    // Simulate a network call
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        // viewState = _notes.isEmpty ? "empty" : "loaded";
        viewState = "loaded"; // Forcing loaded state with hardcoded data
      });
    });
  }

  void _signOut() {
    // TODO: implement
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const AuthScreen()),
    );
  }

  void _navigateToAddNote() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => const AddEditNoteScreen()));
  }

  void _navigateToNoteDetail(Note note) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => NoteDetailScreen(note: note)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notey'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _signOut,
            tooltip: 'Sign Out',
          ),
        ],
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: _buildBody(),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToAddNote,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildBody() {
    switch (viewState) {
      case "loading":
        return const LoadingIndicator();
      case "empty":
        return const EmptyState();
      case "loaded":
        return ListView.builder(
          itemCount: _notes.length,
          itemBuilder: (context, index) {
            final note = _notes[index];
            return NoteCard(
              note: note,
              onTap: () => _navigateToNoteDetail(note),
            );
          },
        );
      default:
        return const EmptyState();
    }
  }
}

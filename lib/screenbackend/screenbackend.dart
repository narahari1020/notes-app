import 'package:flutter/material.dart';
import 'package:hello_flutter/database/notesdatabase.dart';
import 'package:hello_flutter/screenbackend/notesdialogue.dart';



class NotesScreenBackend extends StatefulWidget {
  const NotesScreenBackend({super.key});
  @override
  State<NotesScreenBackend> createState() => _NotesScreenBackendState();  
 }
class _NotesScreenBackendState extends State<NotesScreenBackend> {
  List<Map<String, dynamic>> notes = [];


  @override
  void initState(){
    super.initState();
      fetchNotes();
    // Load notes from storage or database
    
  }
  Future<void> fetchNotes() async {
    // Simulate fetching notes from a database or API
    final fetchedNotes = await NoteDatabase.instance.getNotes();
    setState(() {
      notes = fetchedNotes;
    });
  }

  final List<Color> noteColors = [
    const Color(0xFFFFF9C4), // Light Yellow
    const Color(0xFFC8E6C9), // Light Green
    const Color(0xFFBBDEFB), // Light Blue
    const Color(0xFFFFCDD2), // Light Red
    const Color(0xFFD1C4E9), // Light Purple
    const Color(0xFFFFE0B2), // Light Orange
    const Color(0xFFB2DFDB), // Light Teal
    const Color(0xFFF8BBD0), // Light Pink
    const Color(0xFFDCEDC8), // Light Lime
    const Color(0xFFFFF3E0), // Light Amber
  ];

  void showNotesDialogue({int? id, String? title, String? description, int? colorIndex}) {
    showDialog<String?>(
      context: context,
      builder: (BuildContext dialogContext) {
        return NotesDialog(
          noteId: id,
          title: title,
          description: description,
          colorIndex: colorIndex ?? 0,
          noteColors: noteColors,
          onNoteSaved: (newtitle, newdescription, newcolorindex) async {
            final currentDate = DateTime.now().toIso8601String();
            if (id == null) {
              await NoteDatabase.instance.addNote(
                newtitle,
                newdescription,
                currentDate,
                currentDate,
                currentDate,
                newcolorindex,
              );
            } else {
              await NoteDatabase.instance.updateNote(
                id,
                newtitle,
                newdescription,
                currentDate,
                currentDate,
                newcolorindex,
              );
            }
          },
        );
      },
    ).then((result) async {
      // If the dialog returned 'delete', remove the note from DB. If 'saved' or null, just refresh.
      if (result == 'delete' && id != null) {
        await NoteDatabase.instance.deleteNote(id);
      }
      fetchNotes();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation:12,
        title: Text("Harry add your Notes"),
        centerTitle: true,
      ),
  floatingActionButton: FloatingActionButton(
    onPressed: () {
      showNotesDialogue(colorIndex: 0);
    },
    backgroundColor: Colors.tealAccent,
    child: const Icon(Icons.add, color: Colors.limeAccent),
  ),
  body: notes.isEmpty
      ? Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.note_alt_rounded, size: 100, color: Colors.grey),
              SizedBox(height: 20),
              Text(
                'No notes available.',
                style: TextStyle(fontSize: 18, color: Colors.redAccent),
              ),
            ],
          ),
        )
      : Padding(
          padding: const EdgeInsets.all(10.0),
          child: ListView.builder(
            itemCount: notes.length,
            itemBuilder: (context, index) {
              final note = notes[index];
              return Card(
                color: noteColors[note['color'] ?? 0],
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: ListTile(
                  title: Text(
                    note['title'] ?? 'Untitled',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    note['description'] ?? 'is empty',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: Icon(Icons.note_alt_rounded),
                  onTap: () {
                    showNotesDialogue(
                      id: note['id'],
                      title: note['title'],
                      description: note['description'],
                      colorIndex: note['color'] ?? 0,
                    );
                  },
                ),
              );
            },
          ),
        ),
              );
            
    }
  }






  

  
  
  
  
  
  
  
  
  
  
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class NotesDialog extends StatefulWidget {
  final int? noteId; // null for new note
  final String? title;
  final String? description;
  final int colorIndex;
  final List<Color> noteColors;
  // callback receives title, description, and selected color index and returns a Future
  final Future<void> Function(String title, String description, int colorIndex) onNoteSaved;

  const NotesDialog({
    super.key,
    this.noteId,
    this.title,
    this.description,
    required this.colorIndex,
    required this.noteColors,
    required this.onNoteSaved,
    //required this.onNotedelete,
  });

  @override
  State<NotesDialog> createState() => _NotesDialogState();
}

class _NotesDialogState extends State<NotesDialog> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  late int selectedColorIndex;

  @override
  void initState() {
    super.initState();
    selectedColorIndex = widget.colorIndex;
    titleController.text = widget.title ?? '';
    descriptionController.text = widget.description ?? '';
  }

  @override
  Widget build(BuildContext context) {
    final String currentDate = DateFormat('E, d MMM').format(DateTime.now());

    return AlertDialog(
      backgroundColor: widget.noteColors[selectedColorIndex],
      shape: BeveledRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
        widget.noteId == null ? 'Add Note' : 'Edit Note',
        style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          if (widget.noteId != null)
        IconButton(
          icon: const Icon(Icons.delete, color: Colors.redAccent),
          tooltip: 'Delete Note',
            onPressed: () {
            // Return a deletion result; the caller will perform the actual delete in the DB.
            Navigator.pop(context, 'delete');
          },
        ),
        ],
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              currentDate,
              style: const TextStyle(
                fontSize: 12,
                color: Color.fromARGB(255, 83, 110, 149),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: descriptionController,
              maxLines: 5,
              decoration: InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Wrap(// it will wrap the colors if they overflow
              spacing: 8,
              children: List.generate(widget.noteColors.length, (index) {
                return GestureDetector(
                  onTap: () {
                    setState(() => selectedColorIndex = index);
                  },
                  child: CircleAvatar(
                    backgroundColor: widget.noteColors[index],
                    radius: 14,
                    child: selectedColorIndex == index
                        ? const Icon(Icons.check, size: 16, color: Color.fromARGB(255, 213, 32, 240))
                        : null,
                  ),
                );
              }),
            ),
          ],
        ),
      ),
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              style: TextButton.styleFrom(
                foregroundColor: Colors.grey[700],
                textStyle: const TextStyle(fontWeight: FontWeight.bold),
              ),
              child: const Text('Cancel'),
            ),
    ElevatedButton(
    onPressed: () {
      // Capture Navigator synchronously to avoid using BuildContext across async gaps.
      final navigator = Navigator.of(context);
      // Call the async save callback, then pop the dialog when the save completes.
      widget.onNoteSaved(
        titleController.text,
        descriptionController.text,
        selectedColorIndex,
      ).then((_) {
        if (!mounted) return;
        navigator.pop('saved');
      }).catchError((err) {
        // Optionally handle errors here. For now, just pop with null so UI refresh still occurs.
        if (!mounted) return;
        navigator.pop(null);
      });
    },
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color.fromARGB(255, 213, 32, 240),
      foregroundColor: Colors.white,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      textStyle: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 16,
        letterSpacing: 1.2,
      ),
      shadowColor: Colors.purpleAccent,
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: const [
        Icon(Icons.save, size: 20),
        SizedBox(width: 8),
        Text('Save'),
      ],
              ),
            ),
          ],
        ),

      ],);
  } }
      

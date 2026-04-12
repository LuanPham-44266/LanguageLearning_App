import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminReadingTab extends StatefulWidget {
  final ColorScheme dync;
  AdminReadingTab({required this.dync});

  @override
  State<AdminReadingTab> createState() => _AdminReadingTabState();
}

class _AdminReadingTabState extends State<AdminReadingTab> {
  final CollectionReference _readingCollection = FirebaseFirestore.instance
      .collection('DataBase')
      .doc('English_Data')
      .collection('Reading');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.transparent,
      body: StreamBuilder<QuerySnapshot>(
        stream: _readingCollection.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
                child: CircularProgressIndicator(color: widget.dync.primary));
          }

          final docs = snapshot.data?.docs ?? [];

          if (docs.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.menu_book_outlined,
                      size: 64, color: widget.dync.onPrimary.withOpacity(0.5)),
                  SizedBox(height: 16),
                  Text('No reading lessons yet',
                      style: TextStyle(color: widget.dync.onPrimary.withOpacity(0.7), fontSize: 18)),
                  SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () => _showAddDialog(context),
                    icon: Icon(Icons.add),
                    label: Text('Add First Lesson'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: widget.dync.primary,
                      foregroundColor: widget.dync.onPrimary,
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: EdgeInsets.all(12),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final doc = docs[index];
              return _LessonCard(
                id: doc.id,
                data: doc.data() as Map<String, dynamic>,
                onEdit: () => _showEditDialog(
                    context, doc.id, doc.data() as Map<String, dynamic>),
                onDelete: () => _deleteLesson(doc.id),
                dync: widget.dync,
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: widget.dync.primary,
        foregroundColor: widget.dync.onPrimary,
        onPressed: () => _showAddDialog(context),
        child: Icon(Icons.add),
      ),
    );
  }

  Future<void> _showAddDialog(BuildContext context) async {
    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (context) => _LessonFormDialog(
        title: 'Add Reading Lesson',
        initialData: null,
        onSave: (data) async {
          await _readingCollection.add(data);
        },
        dync: widget.dync,
      ),
    );

    if (result != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text('Lesson added successfully'),
            backgroundColor: Theme.of(context).colorScheme.secondary),
      );
    }
  }

  Future<void> _showEditDialog(
      BuildContext context, String id, Map<String, dynamic> initialData) async {
    await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (context) => _LessonFormDialog(
        title: 'Edit Reading Lesson',
        initialData: initialData,
        onSave: (data) async {
          await _readingCollection.doc(id).update(data);
        },
        dync: widget.dync,
      ),
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text('Lesson updated successfully'),
            backgroundColor: Theme.of(context).colorScheme.secondary),
      );
    }
  }

  Future<void> _deleteLesson(String id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Lesson'),
        content: Text('Are you sure you want to delete this lesson?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text('Cancel')),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Delete', style: TextStyle(color: Theme.of(context).colorScheme.error)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await _readingCollection.doc(id).delete();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Lesson deleted'), backgroundColor: Theme.of(context).colorScheme.tertiary),
        );
      }
    }
  }
}

class _LessonCard extends StatelessWidget {
  final String id;
  final Map<String, dynamic> data;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final ColorScheme dync;

  const _LessonCard({
    required this.id,
    required this.data,
    required this.onEdit,
    required this.onDelete,
    required this.dync,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ExpansionTile(
        leading: Icon(Icons.menu_book, color: dync.primary),
        title: Text(data['title'] ?? 'Untitled',
            style: TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(
          'Category: ${data['category'] ?? 'General'}',
          style: TextStyle(fontSize: 12, color: Colors.grey),
        ),
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (data['content'] != null) ...[
                  Text('Content:',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  SizedBox(height: 4),
                  Text(
                    data['content'].toString().length > 200
                        ? '${data['content'].toString().substring(0, 200)}...'
                        : data['content'].toString(),
                    style: TextStyle(fontSize: 13),
                  ),
                  SizedBox(height: 12),
                ],
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton.icon(
                      onPressed: onEdit,
                      icon: Icon(Icons.edit, size: 18),
                      label: Text('Edit'),
                    ),
                    TextButton.icon(
                      onPressed: onDelete,
                      icon: Icon(Icons.delete, size: 18, color: Theme.of(context).colorScheme.error),
                      label: Text('Delete', style: TextStyle(color: Theme.of(context).colorScheme.error)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LessonFormDialog extends StatefulWidget {
  final String title;
  final Map<String, dynamic>? initialData;
  final Future<void> Function(Map<String, dynamic>) onSave;
  final ColorScheme dync;

  const _LessonFormDialog({
    required this.title,
    required this.initialData,
    required this.onSave,
    required this.dync,
  });

  @override
  State<_LessonFormDialog> createState() => _LessonFormDialogState();
}

class _LessonFormDialogState extends State<_LessonFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _categoryController;
  late TextEditingController _contentController;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _titleController =
        TextEditingController(text: widget.initialData?['title'] ?? '');
    _categoryController =
        TextEditingController(text: widget.initialData?['category'] ?? '');
    _contentController =
        TextEditingController(text: widget.initialData?['content'] ?? '');
  }

  @override
  void dispose() {
    _titleController.dispose();
    _categoryController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: SizedBox(
        width: MediaQuery.of(context).size.width * 0.8,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _titleController,
                  decoration: InputDecoration(
                      labelText: 'Title', border: OutlineInputBorder()),
                  validator: (v) =>
                      v?.isEmpty ?? true ? 'Title is required' : null,
                ),
                SizedBox(height: 12),
                TextFormField(
                  controller: _categoryController,
                  decoration: InputDecoration(
                    labelText: 'Category',
                    hintText: 'e.g. Vocabulary, Grammar, Dialogues',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) =>
                      v?.isEmpty ?? true ? 'Category is required' : null,
                ),
                SizedBox(height: 12),
                TextFormField(
                  controller: _contentController,
                  decoration: InputDecoration(
                    labelText: 'Content',
                    hintText: 'Lesson content...',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 5,
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isLoading ? null : () => Navigator.pop(context),
          child: Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _isLoading ? null : _save,
          style: ElevatedButton.styleFrom(
              backgroundColor: widget.dync.primary,
              foregroundColor: widget.dync.onPrimary),
          child: _isLoading
              ? SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                      strokeWidth: 2, color: widget.dync.onPrimary))
              : Text('Save'),
        ),
      ],
    );
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    try {
      await widget.onSave({
        'title': _titleController.text.trim(),
        'category': _categoryController.text.trim(),
        'content': _contentController.text.trim(),
      });
      if (mounted) Navigator.pop(context, {});
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Theme.of(context).colorScheme.error),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }
}

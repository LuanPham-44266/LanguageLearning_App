import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminListeningTab extends StatefulWidget {
  final ColorScheme dync;
  AdminListeningTab({required this.dync});

  @override
  State<AdminListeningTab> createState() => _AdminListeningTabState();
}

class _AdminListeningTabState extends State<AdminListeningTab> {
  final DocumentReference<Map<String, dynamic>> _listeningDoc =
      FirebaseFirestore.instance.collection('DataBase').doc('Listening');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
        stream: _listeningDoc.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
                child: CircularProgressIndicator(color: widget.dync.primary));
          }

          final doc = snapshot.data;
          final lessons = doc?.data() ?? {};

          if (lessons.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.headphones_outlined,
                      size: 64, color: widget.dync.onPrimary.withOpacity(0.5)),
                  SizedBox(height: 16),
                  Text('No listening lessons yet',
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
            itemCount: lessons.length,
            itemBuilder: (context, index) {
              final key = lessons.keys.elementAt(index);
              final value = lessons[key];
              return _ListeningLessonCard(
                key_: key,
                value: value,
                onEdit: () => _showEditDialog(context, key, value),
                onDelete: () => _deleteLesson(key),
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
      builder: (context) => _ListeningFormDialog(
        title: 'Add Listening Lesson',
        initialKey: null,
        initialValue: null,
        onSave: (key, value) async {
          await _listeningDoc.update({key: value});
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
      BuildContext context, String key, dynamic value) async {
    await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (context) => _ListeningFormDialog(
        title: 'Edit Listening Lesson',
        initialKey: key,
        initialValue: value,
        onSave: (newKey, newValue) async {
          if (newKey != key) {
            await _listeningDoc.update({key: FieldValue.delete()});
          }
          await _listeningDoc.update({newKey: newValue});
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

  Future<void> _deleteLesson(String key) async {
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
      await _listeningDoc.update({key: FieldValue.delete()});
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Lesson deleted'),
              backgroundColor: Theme.of(context).colorScheme.tertiary),
        );
      }
    }
  }
}

class _ListeningLessonCard extends StatelessWidget {
  final String key_;
  final dynamic value;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final ColorScheme dync;

  const _ListeningLessonCard({
    required this.key_,
    required this.value,
    required this.onEdit,
    required this.onDelete,
    required this.dync,
  });

  @override
  Widget build(BuildContext context) {
    final isMap = value is Map;
    final title = isMap ? (value['title'] ?? key_) : key_;
    final url = isMap ? (value['url'] ?? '') : value.toString();

    return Card(
      margin: EdgeInsets.symmetric(vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
            backgroundColor: dync.tertiaryContainer,
            child: Icon(Icons.headphones, color: dync.tertiary)),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (url.isNotEmpty)
              Text(
                url.toString().length > 40
                    ? '${url.toString().substring(0, 40)}...'
                    : url.toString(),
                style: TextStyle(fontSize: 11, color: dync.primary),
              ),
            Container(
              margin: EdgeInsets.only(top: 4),
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: dync.tertiaryContainer,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                'Listening',
                style: TextStyle(
                    fontSize: 10,
                    color: dync.tertiary,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        isThreeLine: true,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(icon: Icon(Icons.edit, size: 20), onPressed: onEdit),
            IconButton(
                icon: Icon(Icons.delete, size: 20, color: Theme.of(context).colorScheme.error),
                onPressed: onDelete),
          ],
        ),
      ),
    );
  }
}

class _ListeningFormDialog extends StatefulWidget {
  final String title;
  final String? initialKey;
  final dynamic initialValue;
  final Future<void> Function(String key, dynamic value) onSave;
  final ColorScheme dync;

  const _ListeningFormDialog({
    required this.title,
    required this.initialKey,
    required this.initialValue,
    required this.onSave,
    required this.dync,
  });

  @override
  State<_ListeningFormDialog> createState() => _ListeningFormDialogState();
}

class _ListeningFormDialogState extends State<_ListeningFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _urlController;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    final isMap = widget.initialValue is Map;
    _titleController = TextEditingController(
      text: isMap
          ? (widget.initialValue['title'] ?? widget.initialKey ?? '')
          : (widget.initialKey ?? ''),
    );
    _urlController = TextEditingController(
      text:
          isMap ? (widget.initialValue['url'] ?? '') : (widget.initialValue?.toString() ?? ''),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _urlController.dispose();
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
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                    labelText: 'Title',
                    hintText: 'Lesson title',
                    border: OutlineInputBorder()),
                validator: (v) => v?.isEmpty ?? true ? 'Title is required' : null,
              ),
              SizedBox(height: 12),
              TextFormField(
                controller: _urlController,
                decoration: InputDecoration(
                    labelText: 'Video/Audio URL',
                    hintText: 'https://youtube.com/...',
                    border: OutlineInputBorder()),
                validator: (v) => v?.isEmpty ?? true ? 'URL is required' : null,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
            onPressed: _isLoading ? null : () => Navigator.pop(context),
            child: Text('Cancel')),
        ElevatedButton(
          onPressed: _isLoading ? null : _save,
          style: ElevatedButton.styleFrom(
              backgroundColor: widget.dync.primary, foregroundColor: widget.dync.onPrimary),
          child: _isLoading
              ? SizedBox(
                  width: 20,
                  height: 20,
                  child:
                      CircularProgressIndicator(strokeWidth: 2, color: widget.dync.onPrimary))
              : Text('Save'),
        ),
      ],
    );
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    try {
      final key = _titleController.text.trim().replaceAll(' ', '_');
      await widget.onSave(key, {
        'title': _titleController.text.trim(),
        'url': _urlController.text.trim(),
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

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminSpeakingTab extends StatefulWidget {
  final ColorScheme dync;
  AdminSpeakingTab({required this.dync});

  @override
  State<AdminSpeakingTab> createState() => _AdminSpeakingTabState();
}

class _AdminSpeakingTabState extends State<AdminSpeakingTab> {
  final CollectionReference _speakingCollection = FirebaseFirestore.instance
      .collection('DataBase')
      .doc('LISTENING')
      .collection('Speaking');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: StreamBuilder<QuerySnapshot>(
        stream: _speakingCollection.snapshots(),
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
                  Icon(Icons.mic_outlined, size: 64, color: widget.dync.onPrimary.withOpacity(0.5)),
                  SizedBox(height: 16),
                  Text('No speaking lessons yet',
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
              return _SpeakingCategoryCard(
                id: doc.id,
                data: doc.data() as Map<String, dynamic>,
                onEdit: () => _showEditDialog(
                    context, doc.id, doc.data() as Map<String, dynamic>),
                onDelete: () => _deleteCategory(doc.id),
                onManageItems: () => _showManageItemsDialog(
                    context, doc.id, doc.data() as Map<String, dynamic>),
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
      builder: (context) => _SpeakingFormDialog(
        title: 'Add Speaking Category',
        initialData: null,
        onSave: (data) async {
          await _speakingCollection.add(data);
        },
        dync: widget.dync,
      ),
    );

    if (result != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text('Category added successfully'),
            backgroundColor: Theme.of(context).colorScheme.secondary),
      );
    }
  }

  Future<void> _showEditDialog(
      BuildContext context, String id, Map<String, dynamic> initialData) async {
    await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (context) => _SpeakingFormDialog(
        title: 'Edit Speaking Category',
        initialData: initialData,
        onSave: (data) async {
          await _speakingCollection.doc(id).update(data);
        },
        dync: widget.dync,
      ),
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text('Category updated'), backgroundColor: Colors.green),
      );
    }
  }

  Future<void> _showManageItemsDialog(BuildContext context, String categoryId,
      Map<String, dynamic> categoryData) async {
    await showDialog(
      context: context,
      builder: (context) => _SpeakingItemsDialog(
        categoryId: categoryId,
        categoryData: categoryData,
        dync: widget.dync,
      ),
    );
  }

  Future<void> _deleteCategory(String id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Category'),
        content: Text('Are you sure you want to delete this category?'),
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
      await _speakingCollection.doc(id).delete();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Category deleted'),
              backgroundColor: Theme.of(context).colorScheme.tertiary),
        );
      }
    }
  }
}

class _SpeakingCategoryCard extends StatelessWidget {
  final String id;
  final Map<String, dynamic> data;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onManageItems;
  final ColorScheme dync;

  const _SpeakingCategoryCard({
    required this.id,
    required this.data,
    required this.onEdit,
    required this.onDelete,
    required this.onManageItems,
    required this.dync,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ExpansionTile(
        leading: CircleAvatar(
            backgroundColor: dync.primaryContainer,
            child: Icon(Icons.mic, color: dync.primary)),
        title: Text(data['name'] ?? 'Untitled',
            style: TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Container(
          margin: EdgeInsets.only(top: 4),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.teal.shade50,
              borderRadius: BorderRadius.circular(10),
            ),
              child: Text(
              'Speaking',
              style: TextStyle(
                  fontSize: 10,
                  color: dync.primary,
                  fontWeight: FontWeight.bold),
            ),
          ),
        ),
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _ActionButton(
                  icon: Icons.list_alt,
                  label: 'Manage Items',
                  color: Colors.teal,
                  onTap: onManageItems,
                ),
                _ActionButton(
                    icon: Icons.edit,
                    label: 'Edit',
                    color: dync.primary,
                    onTap: onEdit),
                _ActionButton(
                    icon: Icons.delete,
                    label: 'Delete',
                    color: Theme.of(context).colorScheme.error,
                    onTap: onDelete),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton(
      {required this.icon,
      required this.label,
      required this.color,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          children: [
            Icon(icon, color: color),
            SizedBox(height: 4),
            Text(label, style: TextStyle(fontSize: 12, color: color)),
          ],
        ),
      ),
    );
  }
}

class _SpeakingFormDialog extends StatefulWidget {
  final String title;
  final Map<String, dynamic>? initialData;
  final Future<void> Function(Map<String, dynamic>) onSave;
  final ColorScheme dync;

  const _SpeakingFormDialog(
      {required this.title, required this.initialData, required this.onSave, required this.dync});

  @override
  State<_SpeakingFormDialog> createState() => _SpeakingFormDialogState();
}

class _SpeakingFormDialogState extends State<_SpeakingFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _nameController =
        TextEditingController(text: widget.initialData?['name'] ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: Form(
        key: _formKey,
        child: TextFormField(
          controller: _nameController,
          decoration: InputDecoration(
              labelText: 'Category Name',
              hintText: 'e.g. Basic Greetings',
              border: OutlineInputBorder()),
          validator: (v) => v?.isEmpty ?? true ? 'Name is required' : null,
        ),
      ),
      actions: [
        TextButton(
            onPressed: _isLoading ? null : () => Navigator.pop(context),
            child: Text('Cancel')),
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
      await widget.onSave({'name': _nameController.text.trim()});
      if (mounted) Navigator.pop(context, {});
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error: $e'), backgroundColor: Theme.of(context).colorScheme.error));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }
}

class _SpeakingItemsDialog extends StatefulWidget {
  final String categoryId;
  final Map<String, dynamic> categoryData;
  final ColorScheme dync;

  const _SpeakingItemsDialog(
      {required this.categoryId, required this.categoryData, required this.dync});

  @override
  State<_SpeakingItemsDialog> createState() => _SpeakingItemsDialogState();
}

class _SpeakingItemsDialogState extends State<_SpeakingItemsDialog> {
  late List<dynamic> _items;

  @override
  void initState() {
    super.initState();
    _items = List.from(widget.categoryData['items'] ?? []);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Manage Items: ${widget.categoryData['name']}'),
      content: SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        height: MediaQuery.of(context).size.height * 0.6,
        child: Column(
          children: [
            Expanded(
              child: _items.isEmpty
                  ? Center(child: Text('No items yet. Add one below.'))
                  : ReorderableListView.builder(
                      itemCount: _items.length,
                      onReorder: (oldIndex, newIndex) {
                        setState(() {
                          if (newIndex > oldIndex) newIndex--;
                          final item = _items.removeAt(oldIndex);
                          _items.insert(newIndex, item);
                        });
                      },
                      itemBuilder: (context, index) {
                        final item = _items[index];
                        final isList = item is List;
                        return Card(
                          key: ValueKey(index),
                          child: ListTile(
                            leading: CircleAvatar(
                                backgroundColor: widget.dync.primary,
                                radius: 14,
                                child: Text('${index + 1}',
                                    style: TextStyle(
                                        color: widget.dync.onPrimary, fontSize: 12))),
                            title: Text(isList ? item[0] : item.toString(),
                                style: TextStyle(fontSize: 13)),
                            subtitle: isList && item.length > 1
                                ? Text('Expected: ${item[1]}',
                                    style: TextStyle(fontSize: 11))
                                : null,
                            trailing: IconButton(
                              icon: Icon(Icons.delete,
                                  color: Theme.of(context).colorScheme.error, size: 20),
                              onPressed: () =>
                                  setState(() => _items.removeAt(index)),
                            ),
                          ),
                        );
                      },
                    ),
            ),
            SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () async {
                final result = await showDialog<List<String>>(
                  context: context,
                  builder: (ctx) => _AddSpeakingItemDialog(),
                );
                if (result != null) {
                  setState(() => _items.add(result));
                }
              },
              icon: Icon(Icons.add),
              label: Text('Add Item'),
              style: ElevatedButton.styleFrom(
                  backgroundColor: widget.dync.primary,
                  foregroundColor: widget.dync.onPrimary),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context), child: Text('Cancel')),
        ElevatedButton(
          onPressed: () async {
            await FirebaseFirestore.instance
                .collection('DataBase')
                .doc('LISTENING')
                .collection('Speaking')
                .doc(widget.categoryId)
                .update({'items': _items});
            if (mounted) Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(
              backgroundColor: widget.dync.primary, foregroundColor: widget.dync.onPrimary),
          child: Text('Save Items'),
        ),
      ],
    );
  }
}

class _AddSpeakingItemDialog extends StatefulWidget {
  @override
  State<_AddSpeakingItemDialog> createState() => _AddSpeakingItemDialogState();
}

class _AddSpeakingItemDialogState extends State<_AddSpeakingItemDialog> {
  final _displayController = TextEditingController();
  final _expectedController = TextEditingController();

  @override
  void dispose() {
    _displayController.dispose();
    _expectedController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Add Speaking Item'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _displayController,
            decoration: InputDecoration(
                labelText: 'Display Text',
                hintText: 'What user sees',
                border: OutlineInputBorder()),
          ),
          SizedBox(height: 12),
          TextField(
            controller: _expectedController,
            decoration: InputDecoration(
                labelText: 'Expected Speech',
                hintText: 'What user should say',
                border: OutlineInputBorder()),
          ),
        ],
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context), child: Text('Cancel')),
        ElevatedButton(
          onPressed: () {
            if (_displayController.text.trim().isEmpty) return;
            Navigator.pop(context, [
              _displayController.text.trim(),
              _expectedController.text.trim(),
            ]);
          },
          style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              foregroundColor: Colors.white),
          child: Text('Add'),
        ),
      ],
    );
  }
}

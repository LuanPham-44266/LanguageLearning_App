import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:langapp/utils/admin_service.dart';

class AdminUsersTab extends StatefulWidget {
  final ColorScheme dync;
  AdminUsersTab({required this.dync});

  @override
  State<AdminUsersTab> createState() => _AdminUsersTabState();
}

class _AdminUsersTabState extends State<AdminUsersTab> {
  final _searchController = TextEditingController();
  String _searchQuery = '';
  String _filterRole = 'all';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildSearchBar(),
        _buildFilterChips(),
        Expanded(
          child: StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance.collection('user').snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              }

              final allDocs = snapshot.data?.docs ?? [];
              final filteredDocs = allDocs.where((doc) {
                final email = doc.id.toLowerCase();
                final role = doc.data().toString().contains('role')
                    ? (doc.data() as Map)['role'] ?? 'user'
                    : 'user';
                final name = (doc.data() as Map)['name'] ?? '';

                bool matchesSearch =
                    email.contains(_searchQuery.toLowerCase()) ||
                        name
                            .toString()
                            .toLowerCase()
                            .contains(_searchQuery.toLowerCase());
                bool matchesRole = _filterRole == 'all' || role == _filterRole;

                return matchesSearch && matchesRole;
              }).toList();

              if (filteredDocs.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.people_outline,
                          size: 64, color: Colors.white54),
                      SizedBox(height: 16),
                      Text(
                        'No users found',
                        style: TextStyle(color: Colors.white70, fontSize: 18),
                      ),
                    ],
                  ),
                );
              }

              return ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                itemCount: filteredDocs.length,
                itemBuilder: (context, index) {
                  final doc = filteredDocs[index];
                  return _UserCard(
                    email: doc.id,
                    data: doc.data() as Map<String, dynamic>,
                    onDelete: () => _deleteUser(doc.id),
                    onToggleRole: () =>
                        _toggleRole(doc.id, doc.data() as Map<String, dynamic>),
                    cs: widget.dync,
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: EdgeInsets.all(12),
      child: TextField(
        controller: _searchController,
        style: TextStyle(color: widget.dync.onSurface),
        decoration: InputDecoration(
          hintText: 'Search by email or name...',
          hintStyle: TextStyle(color: widget.dync.onSurfaceVariant),
          prefixIcon: Icon(Icons.search, color: widget.dync.onSurfaceVariant),
          filled: true,
          fillColor: widget.dync.surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
        onChanged: (value) => setState(() => _searchQuery = value),
      ),
    );
  }

  Widget _buildFilterChips() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
            _FilterChip(
              label: 'All',
              selected: _filterRole == 'all',
              onSelected: () => setState(() => _filterRole = 'all'),
              cs: widget.dync,
            ),
            SizedBox(width: 8),
            _FilterChip(
              label: 'Students',
              selected: _filterRole == 'user',
              onSelected: () => setState(() => _filterRole = 'user'),
              cs: widget.dync,
            ),
            SizedBox(width: 8),
            _FilterChip(
              label: 'Admins',
              selected: _filterRole == 'admin',
              onSelected: () => setState(() => _filterRole = 'admin'),
              cs: widget.dync,
            ),
        ],
      ),
    );
  }

  Future<void> _deleteUser(String email) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete User'),
        content: Text(
            'Are you sure you want to delete $email? This cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Delete', style: TextStyle(color: Theme.of(context).colorScheme.error)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      try {
        await FirebaseFirestore.instance.collection('user').doc(email).delete();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text('User deleted successfully'),
                backgroundColor: Theme.of(context).colorScheme.secondary),
          );
        }
      } catch (err) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Failed to delete user: $err'),
                backgroundColor: Theme.of(context).colorScheme.error),
            );
          }
      }
    }
  }

  Future<void> _toggleRole(String email, Map<String, dynamic> data) async {
    final currentRole = data['role'] ?? 'user';
    final newRole = currentRole == 'admin' ? 'user' : 'admin';

    try {
      await FirebaseFirestore.instance
          .collection('user')
          .doc(email)
          .update({'role': newRole});
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${data['name'] ?? email} is now $newRole'),
            backgroundColor: Theme.of(context).colorScheme.secondary,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to update role: $e'),
              backgroundColor: Theme.of(context).colorScheme.error),
          );
      }
    }
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onSelected;
  final ColorScheme cs;

  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onSelected,
    required this.cs,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onSelected,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? cs.primary : cs.onSurface.withOpacity(0.2),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? cs.primary : cs.onSurface.withOpacity(0.3),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? cs.onPrimary : cs.onSurface.withOpacity(0.7),
            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}

class _UserCard extends StatelessWidget {
  final String email;
  final Map<String, dynamic> data;
  final VoidCallback onDelete;
  final VoidCallback onToggleRole;
  final ColorScheme cs;

  const _UserCard({
    required this.email,
    required this.data,
    required this.onDelete,
    required this.onToggleRole,
    required this.cs,
  });

  @override
  Widget build(BuildContext context) {
    final name = data['name'] ?? 'No name';
    final role = data['role'] ?? 'user';
    final isAdmin = role == 'admin';

    return Card(
      margin: EdgeInsets.symmetric(vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: isAdmin ? cs.primary : const Color(0xFF0EA5E9),
          child: Text(
            (name != 'No name' ? name[0] : 'U').toUpperCase(),
            style: TextStyle(color: cs.onPrimary, fontWeight: FontWeight.bold),
          ),
        ),
        title: Text(
          name,
          style: TextStyle(fontWeight: FontWeight.w600, color: cs.onSurface),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(email, style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant)),
            SizedBox(height: 4),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: isAdmin ? cs.primaryContainer : const Color(0xFFF0F9FF),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                role,
                style: TextStyle(
                  fontSize: 10,
                  color: isAdmin ? cs.onPrimaryContainer : const Color(0xFF0369A1),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        isThreeLine: true,
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            if (value == 'delete') onDelete();
            if (value == 'role') onToggleRole();
          },
          itemBuilder: (context) => [
            PopupMenuItem(
              value: 'role',
              child: Row(
                children: [
                  Icon(isAdmin ? Icons.person : Icons.admin_panel_settings, size: 20),
                  SizedBox(width: 8),
                  Text(isAdmin ? 'Make Student' : 'Make Admin'),
                ],
              ),
            ),
            PopupMenuItem(
              value: 'delete',
              child: Row(
                children: [
                  Icon(Icons.delete, size: 20, color: cs.error),
                  SizedBox(width: 8),
                  Text('Delete', style: TextStyle(color: cs.error)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

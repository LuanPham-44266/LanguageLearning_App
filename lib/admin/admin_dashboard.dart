import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:langapp/admin/admin_users.dart';
import 'package:langapp/admin/admin_reading.dart';
import 'package:langapp/admin/admin_listening.dart';
import 'package:langapp/admin/admin_speaking.dart';
import 'package:langapp/screens/login_page.dart';
import 'package:langapp/utils/admin_service.dart';

class AdminDashboard extends StatefulWidget {
  final User user;
  final ColorScheme dync;
  AdminDashboard({required this.user, required this.dync});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  int _selectedIndex = 0;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _selectedIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _navigateToTab(int index) {
    setState(() => _selectedIndex = index);
    _pageController.animateToPage(
      index,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  Future<Map<String, int>> _loadStats() async {
    final totalUsers = await AdminService.getTotalUserCount();
    final totalAdmins = await AdminService.getTotalAdminCount();
    return {
      'users': totalUsers,
      'admins': totalAdmins,
      'total': totalUsers + totalAdmins
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.dync.primary,
      appBar: AppBar(
        backgroundColor: widget.dync.primary,
        foregroundColor: widget.dync.onPrimary,
        title: Text(_getTitle()),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: _signOut,
            tooltip: 'Sign Out',
          ),
        ],
      ),
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) => setState(() => _selectedIndex = index),
        children: [
          _DashboardTab(
            dync: widget.dync,
            loadStats: _loadStats,
            onNavigate: _navigateToTab,
          ),
          AdminUsersTab(dync: widget.dync),
          AdminReadingTab(dync: widget.dync),
          AdminListeningTab(dync: widget.dync),
          AdminSpeakingTab(dync: widget.dync),
        ],
      ),
      bottomNavigationBar: Container(
        margin: EdgeInsets.only(left: 8, right: 8, bottom: 8),
        decoration: BoxDecoration(
          color: widget.dync.inversePrimary,
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _NavItem(
                  icon: Icons.dashboard,
                  label: 'Dashboard',
                  isSelected: _selectedIndex == 0,
                  onTap: () => _navigateToTab(0),
                  activeColor: widget.dync.primary,
                  inactiveColor: widget.dync.onPrimary.withOpacity(0.5),
                  onPrimary: widget.dync.onPrimary,
                ),
                _NavItem(
                  icon: Icons.people,
                  label: 'Users',
                  isSelected: _selectedIndex == 1,
                  onTap: () => _navigateToTab(1),
                  activeColor: widget.dync.primary,
                  inactiveColor: widget.dync.onPrimary.withOpacity(0.5),
                  onPrimary: widget.dync.onPrimary,
                ),
                _NavItem(
                  icon: Icons.menu_book,
                  label: 'Reading',
                  isSelected: _selectedIndex == 2,
                  onTap: () => _navigateToTab(2),
                  activeColor: widget.dync.primary,
                  inactiveColor: widget.dync.onPrimary.withOpacity(0.5),
                  onPrimary: widget.dync.onPrimary,
                ),
                _NavItem(
                  icon: Icons.headphones,
                  label: 'Listening',
                  isSelected: _selectedIndex == 3,
                  onTap: () => _navigateToTab(3),
                  activeColor: widget.dync.primary,
                  inactiveColor: widget.dync.onPrimary.withOpacity(0.5),
                  onPrimary: widget.dync.onPrimary,
                ),
                _NavItem(
                  icon: Icons.mic,
                  label: 'Speaking',
                  isSelected: _selectedIndex == 4,
                  onTap: () => _navigateToTab(4),
                  activeColor: widget.dync.primary,
                  inactiveColor: widget.dync.onPrimary.withOpacity(0.5),
                  onPrimary: widget.dync.onPrimary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _getTitle() {
    switch (_selectedIndex) {
      case 0:
        return 'Admin Dashboard';
      case 1:
        return 'User Management';
      case 2:
        return 'Reading Lessons';
      case 3:
        return 'Listening Lessons';
      case 4:
        return 'Speaking Lessons';
      default:
        return 'Admin';
    }
  }

  Future<void> _signOut() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Sign Out'),
        content: Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Sign Out', style: TextStyle(color: Theme.of(context).colorScheme.error)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await AdminService.signOut();
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => LoginPage(dync: widget.dync),
          ),
        );
      }
    }
  }
}

class _DashboardTab extends StatelessWidget {
  final ColorScheme dync;
  final Future<Map<String, int>> Function() loadStats;
  final void Function(int index) onNavigate;

  const _DashboardTab({
    required this.dync,
    required this.loadStats,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, int>>(
      future: loadStats(),
      builder: (context, snapshot) {
        final stats = snapshot.data ?? {'users': 0, 'admins': 0, 'total': 0};
        final isLoading = snapshot.connectionState == ConnectionState.waiting;
        return SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome, Admin',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: dync.onPrimary,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Manage your app from here',
                style: TextStyle(color: dync.onPrimary.withOpacity(0.7), fontSize: 16),
              ),
              SizedBox(height: 24),
              GridView.count(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 1.4,
                children: [
                  _StatCard(
                    title: 'Total Users',
                    value: isLoading ? '...' : '${stats['total']}',
                    icon: Icons.people,
                    color: Colors.blue,
                  ),
                  _StatCard(
                    title: 'Students',
                    value: isLoading ? '...' : '${stats['users']}',
                    icon: Icons.school,
                    color: Colors.green,
                  ),
                  _StatCard(
                    title: 'Admins',
                    value: isLoading ? '...' : '${stats['admins']}',
                    icon: Icons.admin_panel_settings,
                    color: Colors.purple,
                  ),
                  _StatCard(
                    title: 'Lessons',
                    value: 'View All',
                    icon: Icons.library_books,
                    color: Colors.orange,
                    onTap: () => onNavigate(2),
                  ),
                ],
              ),
              SizedBox(height: 32),
              Text(
                'Quick Actions',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: dync.onPrimary,
                ),
              ),
              SizedBox(height: 12),
              _QuickActionCard(
                title: 'Manage Reading Lessons',
                subtitle: 'Add, edit, or remove vocabulary and grammar content',
                icon: Icons.menu_book,
                color: dync.primary,
                onTap: () => onNavigate(2),
                onPrimary: dync.onPrimary,
              ),
              SizedBox(height: 10),
              _QuickActionCard(
                title: 'Manage Listening Lessons',
                subtitle: 'Update audio and video lesson links',
                icon: Icons.headphones,
                color: dync.tertiary,
                onTap: () => onNavigate(3),
                onPrimary: dync.onPrimary,
              ),
              SizedBox(height: 10),
              _QuickActionCard(
                title: 'Manage Speaking Lessons',
                subtitle: 'Add or modify speech practice categories',
                icon: Icons.mic,
                color: const Color(0xFF0EA5E9),
                onTap: () => onNavigate(4),
                onPrimary: dync.onPrimary,
              ),
              SizedBox(height: 10),
              _QuickActionCard(
                title: 'Manage Users',
                subtitle: 'View, promote, or remove registered users',
                icon: Icons.people,
                color: dync.secondary,
                onTap: () => onNavigate(1),
                onPrimary: dync.onPrimary,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    value,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ),
                Text(
                  title,
                  style: TextStyle(fontSize: 11, color: Theme.of(context).colorScheme.onSurfaceVariant),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final Color activeColor;
  final Color inactiveColor;
  final Color onPrimary;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
    required this.activeColor,
    required this.inactiveColor,
    required this.onPrimary,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: AnimatedContainer(
          duration: Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? activeColor : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: onPrimary, size: 22),
              SizedBox(height: 2),
              Text(
                label,
                style: TextStyle(
                  color: onPrimary,
                  fontSize: 10,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  final Color onPrimary;

  const _QuickActionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
    required this.onPrimary,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: onPrimary.withOpacity(0.12),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 22),
              ),
              SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: onPrimary,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(color: onPrimary.withOpacity(0.7), fontSize: 12),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: onPrimary.withOpacity(0.6), size: 14),
            ],
          ),
        ),
      ),
    );
  }
}

import 'dart:convert';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:langapp/main.dart' show AppTheme;
import 'package:langapp/screens/login_page.dart';
import 'package:langapp/screens/change_password_page.dart';
import 'package:line_icons/line_icons.dart';
import 'package:langapp/l10n/app_translations.dart';

class ImageUploads extends StatefulWidget {
  late ColorScheme dync;
  late final User user;
  late var dphoto;
  late var lang;
  final void Function(String)? onNameChanged;

  ImageUploads({
    Key? key,
    required this.dync,
    required this.user,
    required this.dphoto,
    required this.lang,
    this.onNameChanged,
  }) : super(key: key);

  @override
  _ImageUploadsState createState() => _ImageUploadsState();
}

class _ImageUploadsState extends State<ImageUploads> {
  final ImagePicker _picker = ImagePicker();

  bool get _isVi => AppTranslations.currentLocale.languageCode == 'vi';
  String _t(String vi, String en) => _isVi ? vi : en;

  // DiceBear avatar styles — user can switch between these.
  static const List<String> _avatarStyles = [
    'adventurer', // cartoon outline
    'avataaars', // round avatar (like Duolingo)
    'bottts', // robot
    'croodles', // cute doodle
    'fun-emoji', // emoji style
    'lorelei', // semi-realistic
    'micah', // illustration
    'shapes', // geometric
    'thumbs', // thumbs up style
  ];

  // DiceBear background colors
  static const List<Color> _bgColors = [
    Color(0xFFFF6B6B), // coral red
    Color(0xFFFF9F43), // orange
    Color(0xFFEE5A24), // deep orange
    Color(0xFFFECA57), // yellow
    Color(0xFF1DD1A1), // teal green
    Color(0xFF00D2D3), // cyan
    Color(0xFF54A0FF), // blue
    Color(0xFF5F27CD), // purple
    Color(0xFFC44569), // pink
    Color(0xFF576574), // slate
  ];

  String? _localAvatarPath;
  bool _showDiceBear = false;
  int _selectedStyleIndex = 0;
  int _selectedBgIndex = 0;
  String _displayName = '';

  @override
  void initState() {
    super.initState();
    _initData();
  }

  Future<void> _initData() async {
    // Reload from Firebase Auth to get the live user object
    await FirebaseAuth.instance.currentUser?.reload();
    final liveUser = FirebaseAuth.instance.currentUser;
    if (mounted) {
      setState(() {
        _displayName = liveUser?.displayName ?? widget.user.displayName ?? '';
      });
    }
    await _loadAvatarPrefs();
  }

  /// Generates a DiceBear avatar URL from the user's email — deterministic per user.
  String _getDiceBearUrl() {
    final email = widget.user.email ?? '';
    final seed = Uri.encodeComponent(email.toLowerCase().trim());
    final style = _avatarStyles[_selectedStyleIndex];
    return 'https://api.dicebear.com/7.x/$style/png?seed=$seed&backgroundColor=transparent';
  }

  /// Returns a background color for the DiceBear avatar circle.
  Color get _avatarBgColor => _bgColors[_selectedBgIndex];

  Future<void> _loadAvatarPrefs() async {
    final box = Hive.box('avatarPrefs');
    setState(() {
      _selectedStyleIndex =
          box.get('styleIndex', defaultValue: 1); // avataaars default
      _selectedBgIndex = box.get('bgIndex', defaultValue: 4);
      _localAvatarPath = box.get('localPath');
      _showDiceBear = box.get('showDiceBear', defaultValue: true);
    });
  }

  Future<void> _saveAvatarPrefs() async {
    final box = Hive.box('avatarPrefs');
    await box.put('styleIndex', _selectedStyleIndex);
    await box.put('bgIndex', _selectedBgIndex);
    await box.put('localPath', _localAvatarPath);
    await box.put('showDiceBear', _showDiceBear);
  }

  Future<void> imgFromGallery() async {
    try {
      final pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 400,
        maxHeight: 400,
        imageQuality: 85,
      );
      if (pickedFile != null) {
        setState(() => _localAvatarPath = pickedFile.path);
        await Hive.box('avatarPrefs').put('localPath', pickedFile.path);
        _showAvatarPickerSuccess();
      }
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      _showError('Failed to pick image: $e');
    }
  }

  Future<void> imgFromCamera() async {
    try {
      final pickedFile = await _picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 400,
        maxHeight: 400,
        imageQuality: 85,
      );
      if (pickedFile != null) {
        setState(() => _localAvatarPath = pickedFile.path);
        await Hive.box('avatarPrefs').put('localPath', pickedFile.path);
        _showAvatarPickerSuccess();
      }
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      _showError('Failed to take photo: $e');
    }
  }

  void _showAvatarPickerSuccess() {
    setState(() => _showDiceBear = false);
    _saveAvatarPrefs();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_t('Đã cập nhật ảnh đại diện!', 'Avatar updated!')),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showError(String msg) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(msg), backgroundColor: Colors.red),
      );
    }
  }

  void _showAvatarBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: widget.dync.primary,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.55,
        minChildSize: 0.35,
        maxChildSize: 0.85,
        expand: false,
        builder: (_, scrollController) => _AvatarBottomSheet(
          scrollController: scrollController,
          dync: widget.dync,
          avatarStyles: _avatarStyles,
          bgColors: _bgColors,
          selectedStyleIndex: _selectedStyleIndex,
          selectedBgIndex: _selectedBgIndex,
          getDiceBearUrl: _getDiceBearUrl,
          avatarBgColor: _avatarBgColor,
          onStyleChanged: (idx) {
            setState(() => _selectedStyleIndex = idx);
            _saveAvatarPrefs();
          },
          onBgChanged: (idx) {
            setState(() => _selectedBgIndex = idx);
            _saveAvatarPrefs();
          },
          onUsePhoto: () {
            Navigator.pop(ctx);
            _showPhotoPickerSheet();
          },
          onResetDiceBear: () {
            setState(() {
              _showDiceBear = true;
              _localAvatarPath = null;
            });
            _saveAvatarPrefs();
            Navigator.pop(ctx);
          },
        ),
      ),
    );
  }

  void _showPhotoPickerSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: widget.dync.inversePrimary,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (bc) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: Icon(Icons.photo_library, color: widget.dync.primary),
              title: Text(
                _t('Chọn từ thư viện', 'Choose from Gallery'),
                style: TextStyle(color: widget.dync.primary),
              ),
              onTap: () {
                imgFromGallery();
              },
            ),
            ListTile(
              leading: Icon(Icons.photo_camera, color: widget.dync.primary),
              title: Text(
                _t('Chụp ảnh', 'Take a Photo'),
                style: TextStyle(color: widget.dync.primary),
              ),
              onTap: () {
                imgFromCamera();
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.dync.primary,
      appBar: AppBar(
        backgroundColor: widget.dync.primary,
        title: Text(
          _t('Hồ sơ', 'Profile'),
          style: TextStyle(color: widget.dync.onPrimary),
        ),
        iconTheme: IconThemeData(color: widget.dync.onPrimary),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: <Widget>[
              // --- Avatar display ---
              Stack(
                alignment: Alignment.center,
                children: [
                  // DiceBear or local photo
                  _buildAvatarCircle(),
                  // Pencil button (triggers avatar bottom sheet)
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: _showAvatarBottomSheet,
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: widget.dync.secondary,
                          border: Border.all(
                            color: widget.dync.primary,
                            width: 2,
                          ),
                        ),
                        child: const Icon(
                          LineIcons.alternatePencil,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              // DiceBear style name label
              Text(
                _showDiceBear
                    ? '${_t('Ảnh đại diện', 'Cartoon avatar')} • ${_avatarStyles[_selectedStyleIndex]}'
                    : _t('Ảnh tùy chỉnh', 'Custom photo'),
                style: TextStyle(
                  fontSize: 12,
                  color: widget.dync.onPrimary.withValues(alpha: 0.5),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                _displayName.isNotEmpty ? _displayName : "User",
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: widget.dync.onPrimary,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                widget.user.email?.toString() ?? "",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: widget.dync.onPrimary.withOpacity(0.7),
                    ),
              ),
              const SizedBox(height: 24),
              // Menu Items
              _buildMenuSection(
                title: _t('Ngôn ngữ', 'Language'),
                items: <_MenuItem>[
                  _MenuItem(
                    icon: LineIcons.language,
                    title: _t('Giao diện', 'Interface'),
                    subtitle: _isVi ? 'Tiếng Việt' : 'English',
                    onTap: () => _showLanguageSwitcher(context),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildMenuSection(
                title: _t('Tài khoản', 'Account'),
                items: <_MenuItem>[
                  _MenuItem(
                    icon: LineIcons.lock,
                    title: _t('Đổi mật khẩu', 'Change Password'),
                    subtitle: _t('Cập nhật mật khẩu tài khoản', 'Update your account password'),
                    onTap: () => _openChangePassword(context),
                  ),
                  _MenuItem(
                    icon: LineIcons.cog,
                    title: _t('Cài đặt', 'Settings'),
                    subtitle: _t('Cấu hình ứng dụng', 'App preferences and configuration'),
                    onTap: () => _openSettings(context),
                  ),
                  _MenuItem(
                    icon: LineIcons.user,
                    title: _t('Chỉnh sửa hồ sơ', 'Edit Profile'),
                    subtitle: _t('Cập nhật thông tin cá nhân', 'Update your profile information'),
                    onTap: () => _openEditProfile(context),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildMenuSection(
                title: _t('Giới thiệu', 'About'),
                items: <_MenuItem>[
                  _MenuItem(
                    icon: LineIcons.infoCircle,
                    title: _t('Thông tin', 'Information'),
                    subtitle: _t('Về ứng dụng và trợ giúp', 'About the app and help'),
                    onTap: () => _openInformation(context),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildMenuSection(
                title: '',
                items: <_MenuItem>[
                  _MenuItem(
                    icon: LineIcons.alternateSignIn,
                    title: _t('Đăng xuất', 'Logout'),
                    subtitle: 'Sign out of your account',
                    textColor: Colors.red,
                    onTap: () => _handleLogout(context),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Builds the avatar circle — DiceBear, local photo, or default icon.
  Widget _buildAvatarCircle() {
    if (_localAvatarPath != null && File(_localAvatarPath!).existsSync()) {
      return CircleAvatar(
        radius: 60,
        backgroundColor: _avatarBgColor,
        child: CircleAvatar(
          radius: 58,
          backgroundImage: FileImage(File(_localAvatarPath!)),
        ),
      );
    }
    if (_showDiceBear) {
      return CircleAvatar(
        radius: 60,
        backgroundColor: _avatarBgColor,
        child: ClipOval(
          child: Image.network(
            _getDiceBearUrl(),
            width: 120,
            height: 120,
            fit: BoxFit.cover,
            loadingBuilder: (_, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Center(
                child: CircularProgressIndicator(
                  color: widget.dync.secondary,
                  strokeWidth: 2,
                ),
              );
            },
            errorBuilder: (_, __, ___) => CircleAvatar(
              radius: 60,
              backgroundColor: _avatarBgColor,
              child: Icon(Icons.person, size: 60, color: Colors.white),
            ),
          ),
        ),
      );
    }
    // No local image and not showing DiceBear — fallback
    return CircleAvatar(
      radius: 60,
      backgroundColor: _avatarBgColor,
      child: Icon(Icons.person, size: 60, color: Colors.white),
    );
  }

  Widget _buildMenuSection({
    required String title,
    required List<_MenuItem> items,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (title.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(left: 8, bottom: 8),
            child: Text(
              title,
              style: TextStyle(
                color: widget.dync.onPrimary.withOpacity(0.6),
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        Container(
          decoration: BoxDecoration(
            color: widget.dync.primaryContainer.withOpacity(0.3),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: items.map((item) {
              return ListTile(
                leading: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: widget.dync.primaryContainer,
                  ),
                  child: Icon(
                    item.icon,
                    color: item.textColor ?? widget.dync.primary,
                  ),
                ),
                title: Text(
                  item.title,
                  style: TextStyle(
                    color: item.textColor ?? widget.dync.onPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Text(
                  item.subtitle,
                  style: TextStyle(
                    color: widget.dync.onPrimary.withOpacity(0.6),
                    fontSize: 12,
                  ),
                ),
                trailing: item.textColor == null
                    ? Icon(
                        LineIcons.angleRight,
                        color: widget.dync.onPrimary.withValues(alpha: 0.5),
                      )
                    : null,
                onTap: item.onTap,
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  void _openSettings(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: widget.dync.primary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _SettingsSheet(dync: widget.dync),
    );
  }

  void _openEditProfile(BuildContext context) async {
    final newName = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: widget.dync.primary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _EditProfileSheet(
        dync: widget.dync,
        user: widget.user,
        avatarStyleIndex: _selectedStyleIndex,
        avatarBgIndex: _selectedBgIndex,
        showDiceBear: _showDiceBear,
        localAvatarPath: _localAvatarPath,
      ),
    );

    // If profile was updated, update local state and Hive
    if (newName != null && mounted) {
      final langBox = Hive.box("LocalDB");
      final langData = langBox.get("Lang");
      if (langData != null && langData["1"] != null) {
        final updatedLang = Map<String, dynamic>.from(langData);
        updatedLang["1"] = Map<String, dynamic>.from(updatedLang["1"]);
        updatedLang["1"]["userName"] = newName;
        langBox.put("Lang", updatedLang);
      }
      setState(() {
        _displayName = newName;
      });
      widget.onNameChanged?.call(newName);
    }
  }

  void _openInformation(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: widget.dync.primary,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _InformationSheet(dync: widget.dync),
    );
  }

  void _showLanguageSwitcher(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: widget.dync.primary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _t('Chọn ngôn ngữ giao diện', 'Select Interface Language'),
                style: TextStyle(
                  color: widget.dync.onPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20),
              _buildLangTile(
                context: context,
                title: 'Tiếng Việt',
                subtitle: 'Vietnamese',
                flag: '🇻🇳',
                isSelected: _isVi,
                onTap: () async {
                  await AppTranslations.setLocale('vi');
                  if (context.mounted) Navigator.pop(context);
                  setState(() {});
                },
              ),
              SizedBox(height: 12),
              _buildLangTile(
                context: context,
                title: 'English',
                subtitle: 'English',
                flag: '🇺🇸',
                isSelected: !_isVi,
                onTap: () async {
                  await AppTranslations.setLocale('en');
                  if (context.mounted) Navigator.pop(context);
                  setState(() {});
                },
              ),
              SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLangTile({
    required BuildContext context,
    required String title,
    required String subtitle,
    required String flag,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? widget.dync.secondary.withValues(alpha: 0.2) : widget.dync.primaryContainer.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? widget.dync.secondary : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Text(flag, style: TextStyle(fontSize: 28)),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: widget.dync.onPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: widget.dync.onPrimary.withValues(alpha: 0.6),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle, color: widget.dync.secondary),
          ],
        ),
      ),
    );
  }

  void _openChangePassword(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChangePasswordPage(dync: widget.dync),
      ),
    );
  }

  void _handleLogout(BuildContext context) async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: widget.dync.primaryContainer,
        title: Text(
          _t('Đăng xuất', 'Logout'),
          style: TextStyle(color: widget.dync.primary),
        ),
        content: Text(
          _t('Bạn có chắc muốn đăng xuất?', 'Are you sure you want to logout?'),
          style: TextStyle(color: widget.dync.onPrimaryContainer),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              _t('Hủy', 'Cancel'),
              style: TextStyle(color: widget.dync.primary),
            ),
          ),
          TextButton(
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              if (context.mounted) {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (context) => LoginPage(dync: widget.dync),
                  ),
                  (route) => false,
                );
              }
            },
            child: Text(
              _t('Đăng xuất', 'Logout'),
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}

// Avatar picker bottom sheet — style + color + photo options
class _AvatarBottomSheet extends StatefulWidget {
  final ScrollController scrollController;
  final ColorScheme dync;
  final List<String> avatarStyles;
  final List<Color> bgColors;
  final int selectedStyleIndex;
  final int selectedBgIndex;
  final String Function() getDiceBearUrl;
  final Color avatarBgColor;
  final ValueChanged<int> onStyleChanged;
  final ValueChanged<int> onBgChanged;
  final VoidCallback onUsePhoto;
  final VoidCallback onResetDiceBear;

  const _AvatarBottomSheet({
    required this.scrollController,
    required this.dync,
    required this.avatarStyles,
    required this.bgColors,
    required this.selectedStyleIndex,
    required this.selectedBgIndex,
    required this.getDiceBearUrl,
    required this.avatarBgColor,
    required this.onStyleChanged,
    required this.onBgChanged,
    required this.onUsePhoto,
    required this.onResetDiceBear,
  });

  @override
  State<_AvatarBottomSheet> createState() => _AvatarBottomSheetState();
}

class _AvatarBottomSheetState extends State<_AvatarBottomSheet> {
  late int _selectedStyleIndex;
  late int _selectedBgIndex;

  bool get _isVi => AppTranslations.currentLocale.languageCode == 'vi';
  String _t(String vi, String en) => _isVi ? vi : en;

  @override
  void initState() {
    super.initState();
    _selectedStyleIndex = widget.selectedStyleIndex;
    _selectedBgIndex = widget.selectedBgIndex;
  }

  Color get _currentBgColor => widget.bgColors[_selectedBgIndex];

  String _getPreviewUrl() {
    final email = widget.getDiceBearUrl().split('seed=')[1].split('&')[0];
    final style = widget.avatarStyles[_selectedStyleIndex];
    return 'https://api.dicebear.com/7.x/$style/png?seed=$email&backgroundColor=transparent';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: widget.dync.onPrimary.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            _t('Đổi Ảnh Đại Diện', 'Change Avatar'),
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: widget.dync.onPrimary,
            ),
          ),
          const SizedBox(height: 20),

          // Live preview
          Center(
            child: CircleAvatar(
              radius: 45,
              backgroundColor: _currentBgColor,
              child: ClipOval(
                child: Image.network(
                  _getPreviewUrl(),
                  width: 90,
                  height: 90,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Icon(
                    Icons.person,
                    size: 45,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Avatar styles grid
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: widget.avatarStyles.length,
              itemBuilder: (ctx, idx) {
                final isSelected = idx == _selectedStyleIndex;
                return GestureDetector(
                  onTap: () {
                    setState(() => _selectedStyleIndex = idx);
                    widget.onStyleChanged(idx);
                  },
                  child: Container(
                    width: 50,
                    height: 50,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected
                            ? widget.dync.secondary
                            : Colors.transparent,
                        width: 2.5,
                      ),
                      color: widget.dync.primaryContainer,
                    ),
                    child: ClipOval(
                      child: Image.network(
                        'https://api.dicebear.com/7.x/${widget.avatarStyles[idx]}/png'
                        '?seed=${Uri.encodeComponent("preview")}'
                        '&backgroundColor=transparent',
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Icon(
                          Icons.face,
                          color: widget.dync.primary,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),

          // Background color swatches
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: widget.bgColors.length,
              itemBuilder: (ctx, idx) {
                final isSelected = idx == _selectedBgIndex;
                return GestureDetector(
                  onTap: () {
                    setState(() => _selectedBgIndex = idx);
                    widget.onBgChanged(idx);
                  },
                  child: Container(
                    width: 40,
                    height: 40,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: widget.bgColors[idx],
                      border: Border.all(
                        color: isSelected ? Colors.white : Colors.transparent,
                        width: 2.5,
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                  color: widget.bgColors[idx], blurRadius: 6)
                            ]
                          : null,
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),

          // Action buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: widget.onUsePhoto,
                  icon: Icon(Icons.photo, color: widget.dync.primary),
                  label: Text(_t('Ảnh', 'Photo'),
                      style: TextStyle(color: widget.dync.primary)),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: widget.dync.primary),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: widget.onResetDiceBear,
                  icon: Icon(Icons.refresh, color: widget.dync.secondary),
                  label: Text(_t('Đặt lại', 'Reset'),
                      style: TextStyle(color: widget.dync.secondary)),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: widget.dync.secondary),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}

class _MenuItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Color? textColor;

  _MenuItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.textColor,
  });
}

const String _kDarkModeKey = 'dark_mode';
const String _kSoundEffectsKey = 'sound_effects';
const String _kNotificationsKey = 'notifications';

// Settings Bottom Sheet
class _SettingsSheet extends StatefulWidget {
  final ColorScheme dync;

  _SettingsSheet({required this.dync});

  @override
  State<_SettingsSheet> createState() => _SettingsSheetState();
}

class _SettingsSheetState extends State<_SettingsSheet> {
  late Box _settingsBox;
  late bool _soundEnabled;
  late bool _notificationsEnabled;

  @override
  void initState() {
    super.initState();
    _settingsBox = Hive.box("LocalDB");
    _soundEnabled = _settingsBox.get(_kSoundEffectsKey, defaultValue: true);
    _notificationsEnabled =
        _settingsBox.get(_kNotificationsKey, defaultValue: false);
  }

  void _toggleSound(bool value) {
    _settingsBox.put(_kSoundEffectsKey, value);
    setState(() => _soundEnabled = value);
  }

  Future<void> _toggleNotifications(bool value) async {
    if (value) {
      final status = await Permission.notification.request();
      if (!mounted) return;
      if (status.isGranted || status.isLimited) {
        _settingsBox.put(_kNotificationsKey, true);
        setState(() => _notificationsEnabled = true);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Notification permission denied. Please enable it in Settings.',
            ),
            backgroundColor: widget.dync.primary,
          ),
        );
        // Revert switch
        if (mounted) setState(() => _notificationsEnabled = false);
      }
    } else {
      _settingsBox.put(_kNotificationsKey, false);
      setState(() => _notificationsEnabled = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: widget.dync.onPrimary.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          SizedBox(height: 16),
          Text(
            'Settings',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: widget.dync.onPrimary,
            ),
          ),
          SizedBox(height: 16),
          _buildSettingTile(
            icon: Icons.notifications,
            title: 'Notifications',
            subtitle: _notificationsEnabled ? 'Enabled' : 'Disabled',
            dync: widget.dync,
            trailing: Switch(
              value: _notificationsEnabled,
              onChanged: _toggleNotifications,
              activeColor: widget.dync.secondary,
            ),
          ),
          _buildSettingTile(
            icon: Icons.dark_mode,
            title: 'Dark Mode',
            subtitle: 'Toggle dark theme',
            dync: widget.dync,
            trailing: Switch(
              value: AppTheme.isDarkMode(context),
              onChanged: (value) => AppTheme.toggleDarkMode(context, value),
              activeColor: widget.dync.secondary,
            ),
          ),
          _buildSettingTile(
            icon: Icons.volume_up,
            title: 'Sound Effects',
            subtitle: _soundEnabled ? 'Enabled' : 'Disabled',
            dync: widget.dync,
            trailing: Switch(
              value: _soundEnabled,
              onChanged: _toggleSound,
              activeColor: widget.dync.secondary,
            ),
          ),
          SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildSettingTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required ColorScheme dync,
    Widget? trailing,
  }) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          color: dync.primaryContainer,
        ),
        child: Icon(icon, color: dync.primary),
      ),
      title: Text(
        title,
        style: TextStyle(
          color: dync.onPrimary,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          color: dync.onPrimary.withOpacity(0.6),
          fontSize: 12,
        ),
      ),
      trailing: trailing ??
          Icon(
            LineIcons.angleRight,
            color: dync.onPrimary.withOpacity(0.5),
          ),
    );
  }
}

// Edit Profile Bottom Sheet
class _EditProfileSheet extends StatefulWidget {
  final ColorScheme dync;
  final User user;
  // Avatar data passed from parent
  final int avatarStyleIndex;
  final int avatarBgIndex;
  final bool showDiceBear;
  final String? localAvatarPath;

  _EditProfileSheet({
    required this.dync,
    required this.user,
    required this.avatarStyleIndex,
    required this.avatarBgIndex,
    required this.showDiceBear,
    this.localAvatarPath,
  });

  @override
  State<_EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends State<_EditProfileSheet> {
  late TextEditingController _nameController;
  bool _isLoading = false;

  bool get _isVi => AppTranslations.currentLocale.languageCode == 'vi';
  String _t(String vi, String en) => _isVi ? vi : en;

  // Avatar styles - must be duplicated here for DiceBear URL generation
  static const List<String> _avatarStyles = [
    'adventurer', // cartoon outline
    'avataaars', // round avatar (like Duolingo)
    'bottts', // robot
    'croodles', // cute doodle
    'fun-emoji', // emoji style
    'lorelei', // semi-realistic
    'micah', // illustration
    'shapes', // geometric
    'thumbs', // thumbs up style
  ];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: widget.user.displayName?.toString() ?? '',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  /// Uploads local avatar image to Firebase Storage and returns the download URL
  Future<String?> _uploadAvatarToStorage(String localPath) async {
    try {
      final file = File(localPath);
      if (!await file.exists()) {
        print('Avatar file does not exist: $localPath');
        return null;
      }

      final destination = 'avatars/${widget.user.email}/avatar.jpg';
      final ref = firebase_storage.FirebaseStorage.instance.ref(destination);

      // Upload the file
      await ref.putFile(
        file,
        firebase_storage.SettableMetadata(
          contentType: 'image/jpeg',
          customMetadata: {'uploadedBy': widget.user.email ?? ''},
        ),
      );

      // Get the download URL
      final downloadUrl = await ref.getDownloadURL();
      print('Avatar uploaded successfully: $downloadUrl');
      return downloadUrl;
    } catch (e) {
      print('Error uploading avatar: $e');
      return null;
    }
  }

  /// Returns the DiceBear avatar URL based on current settings
  String _getDiceBearAvatarUrl() {
    final email = widget.user.email ?? '';
    final seed = Uri.encodeComponent(email.toLowerCase().trim());
    final style = _avatarStyles[widget.avatarStyleIndex];
    return 'https://api.dicebear.com/7.x/$style/png?seed=$seed&backgroundColor=transparent';
  }

  Future<void> _updateProfile() async {
    if (_nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_t('Vui lòng nhập tên', 'Please enter a name')),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // Update Firebase Auth display name
      await widget.user.updateDisplayName(_nameController.text.trim());

      // Prepare avatar data for Firestore
      Map<String, dynamic> avatarData = {
        'avatarStyleIndex': widget.avatarStyleIndex,
        'avatarBgIndex': widget.avatarBgIndex,
        'showDiceBear': widget.showDiceBear,
        'avatarType': widget.showDiceBear ? 'dicebear' : 'custom',
      };

      // Upload custom avatar if it's a local file
      if (!widget.showDiceBear && widget.localAvatarPath != null) {
        final downloadUrl =
            await _uploadAvatarToStorage(widget.localAvatarPath!);
        if (downloadUrl != null) {
          avatarData['avatarUrl'] = downloadUrl;
        }
      } else if (widget.showDiceBear) {
        // Save DiceBear URL
        avatarData['avatarUrl'] = _getDiceBearAvatarUrl();
      }

      // Update Firestore user document with name AND avatar data
      await FirebaseFirestore.instance
          .collection('user')
          .doc(widget.user.email)
          .set({
        'name': _nameController.text.trim(),
        'displayName': _nameController.text.trim(),
        ...avatarData,
      }, SetOptions(merge: true));

      final newName = _nameController.text.trim();

      // Update Hive LocalDB so profile_page sees the new name
      final langBox = Hive.box("LocalDB");
      final langData = langBox.get("Lang");
      if (langData != null && langData["1"] != null) {
        final updatedLang = Map<String, dynamic>.from(langData);
        updatedLang["1"] = Map<String, dynamic>.from(updatedLang["1"]);
        updatedLang["1"]["userName"] = newName;
        await langBox.put("Lang", updatedLang);
      }

      setState(() {
        _isLoading = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_t('Cập nhật hồ sơ thành công!', 'Profile updated successfully!')),
            backgroundColor: Colors.green,
            duration: const Duration(milliseconds: 1500),
          ),
        );
        await Future.delayed(const Duration(milliseconds: 300));
        Navigator.pop(context, newName);
      }
    } catch (e) {
      print('Error updating profile: $e');
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_t('Cập nhật hồ sơ thất bại: $e', 'Failed to update profile: $e')),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: widget.dync.onPrimary.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          SizedBox(height: 16),
          Text(
            _t('Chỉnh sửa hồ sơ', 'Edit Profile'),
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: widget.dync.onPrimary,
            ),
          ),
          SizedBox(height: 24),
          TextField(
            controller: _nameController,
            enabled: !_isLoading,
            style: TextStyle(color: widget.dync.onPrimary),
            decoration: InputDecoration(
              labelText: 'Display Name',
              labelStyle:
                  TextStyle(color: widget.dync.onPrimary.withOpacity(0.7)),
              prefixIcon: Icon(Icons.person, color: widget.dync.primary),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: widget.dync.primaryContainer),
                borderRadius: BorderRadius.circular(12),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: widget.dync.secondary),
                borderRadius: BorderRadius.circular(12),
              ),
              filled: true,
              fillColor: widget.dync.primaryContainer.withOpacity(0.3),
            ),
          ),
          SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _isLoading ? null : _updateProfile,
              style: ElevatedButton.styleFrom(
                backgroundColor: widget.dync.secondary,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: _isLoading
                  ? SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : Text(
                      _t('Lưu thay đổi', 'Save Changes'),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
          ),
          SizedBox(height: 16),
        ],
      ),
    );
  }
}

// Information Bottom Sheet
class _InformationSheet extends StatelessWidget {
  final ColorScheme dync;

  _InformationSheet({required this.dync});

  bool get _isVi => AppTranslations.currentLocale.languageCode == 'vi';
  String _t(String vi, String en) => _isVi ? vi : en;

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          padding: EdgeInsets.all(16),
          child: ListView(
            controller: scrollController,
            children: <Widget>[
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: dync.onPrimary.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              SizedBox(height: 16),
              Text(
                _t('Ứng dụng học tiếng Anh', 'English Learning App'),
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: dync.onPrimary,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8),
              Text(
                _t('Phiên bản 1.0.0', 'Version 1.0.0'),
                style: TextStyle(
                  color: dync.onPrimary.withValues(alpha: 0.6),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24),
              _buildInfoSection(
                title: _t('Về ứng dụng', 'About the App'),
                content: _t(
                  'Ứng dụng học tiếng Anh được thiết kế để giúp bạn học tiếng Anh qua các bài học tương tác, bài tập thực hành và các cuộc hội thoại thực tế. Ứng dụng bao gồm bốn kỹ năng chính: Đọc, Nghe, Nói và Viết.',
                  'English Learning App is designed to help you learn English through interactive lessons, practice exercises, and real conversations. Our app covers all four key skills: Reading, Listening, Speaking, and Writing.',
                ),
                dync: dync,
              ),
              _buildInfoSection(
                title: _t('Cách sử dụng', 'How to Use'),
                content: _t(
                  '• Bắt đầu với Đọc để học từ vựng\n• Luyện Nghe với các bài nghe\n• Cải thiện Nói qua luyện phát âm\n• Phát triển kỹ năng Viết với bài tập\n\nHoàn thành bài học để mở khóa nội dung mới!',
                  '• Start with Reading to learn vocabulary\n• Practice Listening with audio lessons\n• Improve Speaking with pronunciation practice\n• Develop Writing skills with exercises\n\nComplete lessons to unlock new content!',
                ),
                dync: dync,
              ),
              _buildInfoSection(
                title: _t('Tính năng', 'Features'),
                content: _t(
                  '• Chuyển văn bản thành giọng nói để phát âm\n• Nhận dạng giọng nói để luyện nói\n• Theo dõi tiến độ học tập\n• Nhiều danh mục kỹ năng\n• Hiểu biết về văn hóa',
                  '• Text-to-Speech for pronunciation\n• Speech Recognition for speaking practice\n• Progress tracking\n• Multiple skill categories\n• Cultural insights',
                ),
                dync: dync,
              ),
              SizedBox(height: 16),
              Text(
                _t('© 2024 English Learning App', '© 2024 English Learning App'),
                style: TextStyle(
                  color: dync.onPrimary.withValues(alpha: 0.5),
                  fontSize: 12,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  Widget _buildInfoSection({
    required String title,
    required String content,
    required ColorScheme dync,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: dync.primaryContainer.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: dync.onPrimary,
            ),
          ),
          SizedBox(height: 8),
          Text(
            content,
            style: TextStyle(
              color: dync.onPrimary.withOpacity(0.8),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

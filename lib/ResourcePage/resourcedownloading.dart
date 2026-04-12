import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:langapp/admin/admin_dashboard.dart';
import 'package:langapp/progress_brain.dart/progress.dart';
import 'package:langapp/screens/profile_page.dart';
import 'package:langapp/utils/admin_service.dart';

class ResourceBrain {
  Box get box {
    if (Hive.isBoxOpen("LocalDB")) {
      return Hive.box("LocalDB");
    }
    throw Exception(
        "LocalDB box is not open. Make sure Hive is initialized before using ResourceBrain.");
  }

  CollectionReference dataBase =
      FirebaseFirestore.instance.collection('DataBase');
  CollectionReference userBase = FirebaseFirestore.instance.collection('user');
  User? user = FirebaseAuth.instance.currentUser;

  // For English learning, we store data directly without translation
  // since the database already has English content

  Future<void> initaldownloadlang({String? email, String? displayName}) async {
    box.put("current_lang", 1);

    // Store user data in Firestore using passed-in values (safe from stale closures)
    await FirebaseFirestore.instance
        .collection("user")
        .doc((email ?? user?.email ?? '').toLowerCase())
        .set({
      "1": {
        'Selected_lang': ["English", "en", "US"],
        'Progress': [0, 0, 0, 0],
        'name': displayName ?? user?.displayName ?? '',
      },
      "count_lang": 1,
      "leader_board": 0,
    }, SetOptions(merge: true));
    box.put("current_lang", 1);
    box.put("Lang", {
      "1": {
        'Selected_lang': ["English", "en", "US"],
        'Progress': [0, 0, 0, 0],
        'userName': displayName ?? user?.displayName ?? '',
      },
      "count_lang": 1,
      "leader_board": 0,
    });

    // Download English data directly (no translation needed)
    dataBase.doc('English_Data').get().then((value) {
      final data = value.data();
      if (data == null) return;
      box.put("Data_downloaded", data);

      Map<dynamic, dynamic> RawData = data as Map<dynamic, dynamic>;
      RawData.forEach((key, value) {
        box.put(key.toString(), value);
      });
    });

    dataBase.doc('LISTENING').get().then((value) {
      final data = value.data();
      if (data == null) return;
      box.put('LISTENING', data);

      Map<dynamic, dynamic> ListeningData = data as Map<dynamic, dynamic>;
      ListeningData.forEach((key, value) {
        box.put(key.toString(), value);
      });
    });
  }

  Future<void> addUserdetails(List selectedlang, String email) async {
    await FirebaseFirestore.instance
        .collection("user")
        .doc(email.toLowerCase())
        .set({
      "1": {
        'Selected_lang': selectedlang,
        'Progress': [0, 0, 0, 0],
        'name': user?.displayName.toString(),
      },
      "count_lang": 1,
      "leader_board": 0,
    }, SetOptions(merge: true));
    box.put("current_lang", 1);
    box.put("Lang", {
      "1": {
        'Selected_lang': selectedlang,
        'Progress': [0, 0, 0, 0],
      },
      "count_lang": 1,
      "leader_board": 0,
    });
  }
}

class ResourceDownloading extends StatefulWidget {
  late User user;
  late ColorScheme dync;
  final String? registeredName;
  ResourceDownloading({
    required this.user,
    required this.dync,
    this.registeredName,
  });

  @override
  State<ResourceDownloading> createState() => _ResourceDownloadingState();
}

class _ResourceDownloadingState extends State<ResourceDownloading> {
  @override
  void initState() {
    super.initState();
    _navigateAfterLoad();
  }

  Future<void> _navigateAfterLoad() async {
    progress prog = progress();
    prog.get_firebase_progress();

    await Future.delayed(Duration(seconds: 2));

    if (!mounted) return;

    final email = widget.user.email ?? '';
    // ignore: avoid_print
    print('[ResourceDownloading] checking admin for: $email');

    final isAdmin = await AdminService.isAdmin(email);

    // ignore: avoid_print
    print('[ResourceDownloading] isAdmin result: $isAdmin');

    if (!mounted) return;

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) {
          if (isAdmin) {
            // ignore: avoid_print
            print('[ResourceDownloading] → AdminDashboard');
            return AdminDashboard(user: widget.user, dync: widget.dync);
          }
          // ignore: avoid_print
            print('[ResourceDownloading] → ProfilePage');
            return ProfilePage(user: widget.user, dync: widget.dync, registeredName: widget.registeredName);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.dync.primary,
      body: Center(
        child: CircularProgressIndicator(color: widget.dync.onPrimary),
      ),
    );
  }
}

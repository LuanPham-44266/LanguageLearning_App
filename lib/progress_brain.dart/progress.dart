import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class progress {
  User? user = FirebaseAuth.instance.currentUser;

  Box get box {
    if (Hive.isBoxOpen("LocalDB")) {
      return Hive.box("LocalDB");
    }
    throw Exception("LocalDB box is not open. Make sure Hive is initialized before using progress.");
  }

  List progress_get() {
    List? last_prog = box.get("Progress");
    if (last_prog == null) {
      return [0, 0, 0, 0];
    }
    return last_prog;
  }

  void progress_update(pos) {
    List? last_prog = box.get("Progress");
    if (last_prog == null) {
      last_prog = [0, 0, 0, 0];
    }
    last_prog[pos] += 1;
    box.put("Progress", last_prog);
    this.update_firebase();
  }

  void update_firebase() {
    List? last_prog = box.get("Progress");
    if (last_prog == null) {
      last_prog = [0, 0, 0, 0];
    }

    if (user == null) return;

    CollectionReference userBase =
        FirebaseFirestore.instance.collection('user');

    // Get current leaderboard value or default to 0
    int currentLeaderboard = box.get("Lang")?["leader_board"] ?? 0;

    userBase.doc(this.user!.email.toString()).set({
      'Selected_lang': ["English", "en", "US"],
      'Progress': last_prog,
      'leader_board': currentLeaderboard + 1
    }, SetOptions(merge: true)).catchError((e) {
      print("Error updating Firebase: $e");
    });
  }

  void get_firebase_progress() async {
    if (user == null) return;
    
    CollectionReference userBase =
        FirebaseFirestore.instance.collection('user');
    userBase.doc(this.user!.email.toString()).get().then((value) async {
      final data = value.data();
      if (data == null) return;
      
      if (data is! Map<String, dynamic>) return;
      
      box.put("Lang", data);
      print("Lang data: ${box.get("Lang")}");
      
      // For single language, directly get Progress from root
      if (data['Progress'] != null) {
        box.put("Progress", data['Progress']);
      }
    });
  }
}

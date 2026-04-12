import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AdminService {
  /// 检查用户邮箱是否为管理员角色
  static Future<bool> isAdmin(String email) async {
    final doc = await FirebaseFirestore.instance
        .collection('user')
        .doc(email.toLowerCase())
        .get();
    final role = (doc.data()?['role'] ?? '').toString().trim();
    return role == 'admin';
  }

  /// 获取用户的角色
  static Future<String?> getUserRole(String email) async {
    final doc = await FirebaseFirestore.instance
        .collection('user')
        .doc(email.toLowerCase())
        .get();
    return doc.data()?['role'];
  }

  /// 获取学生用户总数
  static Future<int> getTotalUserCount() async {
    final snapshot = await FirebaseFirestore.instance
        .collection('user')
        .where('role', isEqualTo: 'user')
        .count()
        .get();
    return snapshot.count ?? 0;
  }

  /// 获取管理员用户总数
  static Future<int> getTotalAdminCount() async {
    final snapshot = await FirebaseFirestore.instance
        .collection('user')
        .where('role', isEqualTo: 'admin')
        .count()
        .get();
    return snapshot.count ?? 0;
  }

  /// 登出
  static Future<void> signOut() async {
    await FirebaseAuth.instance.signOut();
  }
}

import 'dart:math';

import 'package:shared_preferences/shared_preferences.dart';

class UserManager {
  static const String _userKey = 'cached_username';

  static Future<String> getOrGenerateUsername() async {
    final prefs = await SharedPreferences.getInstance();

    // محاولة جلب الاسم المخزن
    String? username = prefs.getString(_userKey);

    // إذا لم يوجد اسم، نولد واحد جديد ونحفظه
    if (username == null) {
      final randomId = Random().nextInt(9000) + 1000; // يولد رقم بين 1000 و 9999
      username = 'User_$randomId';
      await prefs.setString(_userKey, username);
    }

    return username;
  }
}
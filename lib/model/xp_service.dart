import '../db/database_helper.dart';

class XPService {
  // ambil xp total
  static Future<int> getXP(int userId) async {
    final dbHelper = DBHelper();
    return await dbHelper.getXPByUserId(userId);
  }

  // tambah xp
  static Future<void> addXP(int userId, int value) async {
    final dbHelper = DBHelper();
    int currentXP = await dbHelper.getXPByUserId(userId);
    await dbHelper.updateXPByUserId(userId, currentXP + value);
  }
}

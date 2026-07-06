import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../features/coupons/models/coupon_action_log.dart';

class LocalHistoryService {
  LocalHistoryService({SharedPreferences? preferences})
      : _preferences = preferences;
  static const historyKey = 'couponManagerHistory';
  static const auditKey = 'couponManagerAudit';
  SharedPreferences? _preferences;

  Future<SharedPreferences> get _prefs async =>
      _preferences ??= await SharedPreferences.getInstance();
  Future<List<String>> getHistory() async =>
      (await _prefs).getStringList(historyKey) ?? [];
  Future<List<String>> saveQuery(String coupon) async {
    final history = await getHistory();
    history
      ..remove(coupon)
      ..insert(0, coupon);
    final limited = history.take(10).toList();
    await (await _prefs).setStringList(historyKey, limited);
    return limited;
  }

  Future<void> clearHistory() async => (await _prefs).remove(historyKey);
  Future<List<CouponActionLog>> getActions() async {
    final values = (await _prefs).getStringList(auditKey) ?? [];
    return values
        .map((value) {
          try {
            return CouponActionLog.fromJson(
                jsonDecode(value) as Map<String, dynamic>);
          } catch (_) {
            return null;
          }
        })
        .whereType<CouponActionLog>()
        .toList();
  }

  Future<List<CouponActionLog>> saveAction(CouponActionLog entry) async {
    final actions = [entry, ...await getActions()].take(20).toList();
    await (await _prefs).setStringList(
        auditKey, actions.map((item) => jsonEncode(item.toJson())).toList());
    return actions;
  }
}

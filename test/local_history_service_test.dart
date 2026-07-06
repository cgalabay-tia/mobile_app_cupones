import 'package:app_cupones_flutter/core/storage/local_history_service.dart';
import 'package:app_cupones_flutter/features/coupons/models/coupon_action_log.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late LocalHistoryService service;
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    service = LocalHistoryService(preferences: await SharedPreferences.getInstance());
  });
  test('mantiene máximo 10 consultas', () async {
    for (var i = 0; i < 12; i++) { await service.saveQuery('$i'); }
    expect(await service.getHistory(), hasLength(10));
    expect((await service.getHistory()).first, '11');
  });
  test('mueve un cupón repetido al inicio', () async {
    await service.saveQuery('1'); await service.saveQuery('2'); await service.saveQuery('1');
    expect(await service.getHistory(), ['1', '2']);
  });
  test('mantiene máximo 20 acciones', () async {
    for (var i = 0; i < 22; i++) {
      await service.saveAction(CouponActionLog(coupon: '$i', action: 'ACTIVADO', reason: 'test', timestamp: DateTime(2026)));
    }
    expect(await service.getActions(), hasLength(20));
  });
}

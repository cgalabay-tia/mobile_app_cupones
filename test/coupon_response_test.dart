import 'package:app_cupones_flutter/features/coupons/models/coupon_response.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CouponResponse', () {
    test('mapea todos los campos y prioriza los aliases indicados', () {
      final model = CouponResponse.fromJson({
        'nro_cupon': '100', 'cupon': '200', 'estado_cupon': 'DISPONIBLE',
        'utilizado': 'NO', 'fecha': '2026-07-05', 'fecha_redencion': 'otra',
        'local_redencion_sgr': 'Sucursal SGR', 'local_redencion_hasar': 'Hasar',
        'caja': '1', 'ticket': '2', 'factura': '3', 'cedula_cliente': '4',
        'nombre_cliente': 'Cliente', 'observacion': 'Ok',
      }, fallbackCoupon: '300');
      expect(model.couponNumber, '100');
      expect(model.redemptionDate, '2026-07-05');
      expect(model.localRedemption, 'Sucursal SGR');
      expect(model.clientName, 'Cliente');
    });
    test('tolera faltantes y usa fallback del cupón', () {
      final model = CouponResponse.fromJson({}, fallbackCoupon: '9999127000000012');
      expect(model.couponNumber, '9999127000000012');
      expect(model.status, '-');
      expect(model.observation, '-');
    });
    test('usa cupon antes del fallback', () {
      final model = CouponResponse.fromJson({'cupon': '123'}, fallbackCoupon: '456');
      expect(model.couponNumber, '123');
    });
    test('usa local hasar cuando no existe SGR', () {
      final model = CouponResponse.fromJson({'local_redencion_hasar': 'Sucursal Hasar'}, fallbackCoupon: '1');
      expect(model.localRedemption, 'Sucursal Hasar');
    });
  });
}

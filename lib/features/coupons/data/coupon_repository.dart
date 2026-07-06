import '../../../core/network/coupon_api_client.dart';
import '../models/coupon_response.dart';

class CouponRepository {
  CouponRepository({CouponApiClient? apiClient})
      : _apiClient = apiClient ?? CouponApiClient();
  final CouponApiClient _apiClient;
  Future<CouponResponse> checkCoupon(String coupon) async =>
      CouponResponse.fromJson(await _apiClient.checkCoupon(coupon),
          fallbackCoupon: coupon);
  Future<void> activateCoupon(String coupon, String reason) async {
    await _apiClient.activateCoupon(coupon, reason);
  }

  Future<void> deactivateCoupon(String coupon, String reason) async {
    await _apiClient.deactivateCoupon(coupon, reason);
  }
}

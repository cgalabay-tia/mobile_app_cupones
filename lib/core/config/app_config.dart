class AppConfig {
  // Hardcodeado por decisión operativa interna. En producción debe moverse a
  // un backend/proxy o a un mecanismo seguro de gestión de secretos.
  static const String baseUrl =
      'http://132.142.160.202:5001/api/v1/pos/service/promotions/coupons';
  static const String apiKey = 'bAyR64FqpRgsL8VQ1jnT2o0Pf1b4kjyR';
  static const String testCoupon = '9999127000000012';
  static const Duration timeout = Duration(seconds: 30);
}

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../config/app_config.dart';
import 'api_exception.dart';

class CouponApiClient {
  CouponApiClient({http.Client? client}) : _client = client ?? http.Client();
  final http.Client _client;

  Future<Map<String, dynamic>> checkCoupon(String coupon) =>
      _request('POST', '/check', {'cupon': coupon});
  Future<Map<String, dynamic>> activateCoupon(String coupon, String reason) =>
      _request('PUT', '/active', {'cupon': coupon, 'motivo': reason});
  Future<Map<String, dynamic>> deactivateCoupon(String coupon, String reason) =>
      _request('PUT', '/inactive', {'cupon': coupon, 'motivo': reason});

  Future<Map<String, dynamic>> _request(
      String method, String path, Map<String, dynamic> body) async {
    try {
      final request =
          http.Request(method, Uri.parse('${AppConfig.baseUrl}$path'))
            ..headers.addAll({
              HttpHeaders.contentTypeHeader: 'application/json',
              'X-API-Key': AppConfig.apiKey
            })
            ..body = jsonEncode(body);
      final streamed = await _client.send(request).timeout(AppConfig.timeout);
      final response = await http.Response.fromStream(streamed);
      if (response.statusCode == 401) {
        throw const ApiException('API key no autorizada o inválida.',
            statusCode: 401);
      }
      if (response.statusCode >= 400) {
        throw ApiException(_httpError(response),
            statusCode: response.statusCode);
      }
      if (response.body.trim().isEmpty) {
        throw const ApiException(
            'La API interna devolvió una respuesta vacía.');
      }
      final decoded = jsonDecode(response.body);
      if (decoded is! Map<String, dynamic>) {
        throw const ApiException(
            'La API interna devolvió un formato inesperado.');
      }
      return decoded;
    } on ApiException {
      rethrow;
    } on TimeoutException {
      throw const ApiException(
          'Tiempo de espera agotado al conectar con la API interna.');
    } on SocketException {
      throw const ApiException(
          'No se pudo conectar con la API interna. Verifique la VPN y la red corporativa.');
    } on FormatException {
      throw const ApiException(
          'La API interna devolvió un formato inesperado.');
    } on http.ClientException {
      throw const ApiException(
          'No se pudo conectar con la API interna. Verifique la VPN y la red corporativa.');
    } catch (_) {
      throw const ApiException('Ocurrió un error inesperado.');
    }
  }

  String _httpError(http.Response response) {
    try {
      final decoded = jsonDecode(response.body);
      if (decoded is Map<String, dynamic>) {
        final value =
            decoded['message'] ?? decoded['detail'] ?? decoded['error'];
        if (value != null && value.toString().trim().isNotEmpty) {
          return value.toString();
        }
      }
    } on FormatException {/* use fallback */}
    return response.statusCode >= 500
        ? 'La API interna presentó un error.'
        : 'La solicitud no pudo completarse (HTTP ${response.statusCode}).';
  }
}

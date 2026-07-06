class CouponResponse {
  const CouponResponse({
    required this.couponNumber,
    required this.status,
    required this.used,
    required this.redemptionDate,
    required this.localRedemption,
    required this.cashRegister,
    required this.ticket,
    required this.invoice,
    required this.clientId,
    required this.clientName,
    required this.observation,
    required this.rawJson,
  });

  final String couponNumber, status, used, redemptionDate, localRedemption;
  final String cashRegister, ticket, invoice, clientId, clientName, observation;
  final Map<String, dynamic> rawJson;

  factory CouponResponse.fromJson(Map<String, dynamic> json,
      {required String fallbackCoupon}) {
    String value(dynamic input) =>
        input == null || input.toString().trim().isEmpty
            ? '-'
            : input.toString();
    return CouponResponse(
      couponNumber: value(json['nro_cupon'] ?? json['cupon'] ?? fallbackCoupon),
      status: value(json['estado_cupon']),
      used: value(json['utilizado']),
      redemptionDate: value(json['fecha'] ?? json['fecha_redencion']),
      localRedemption:
          value(json['local_redencion_sgr'] ?? json['local_redencion_hasar']),
      cashRegister: value(json['caja']),
      ticket: value(json['ticket']),
      invoice: value(json['factura']),
      clientId: value(json['cedula_cliente']),
      clientName: value(json['nombre_cliente']),
      observation: value(json['observacion']),
      rawJson: Map<String, dynamic>.unmodifiable(json),
    );
  }
}

import 'package:flutter/material.dart';
import '../../models/coupon_response.dart';
import 'coupon_status_badge.dart';
import 'json_response_panel.dart';

class CouponResultCard extends StatelessWidget {
  const CouponResultCard(
      {required this.coupon,
      required this.actionsEnabled,
      required this.onActivate,
      required this.onDeactivate,
      super.key});
  final CouponResponse coupon;
  final bool actionsEnabled;
  final VoidCallback onActivate, onDeactivate;
  @override
  Widget build(BuildContext context) {
    final fields = <(String, String)>[
      ('Estado', coupon.status),
      ('Utilizado', coupon.used),
      ('Fecha Redención', coupon.redemptionDate),
      ('Sucursal', coupon.localRedemption),
      ('Caja', coupon.cashRegister),
      ('Ticket', coupon.ticket),
      ('Factura', coupon.invoice),
      ('Cédula cliente', coupon.clientId),
      ('Nombre cliente', coupon.clientName),
      ('Observación', coupon.observation),
    ];
    return Card(
        child: Padding(
            padding: const EdgeInsets.all(20),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                      const Text('Cupón consultado',
                          style:
                              TextStyle(color: Colors.black54, fontSize: 12)),
                      const SizedBox(height: 4),
                      SelectableText(coupon.couponNumber,
                          style: const TextStyle(
                              fontSize: 19, fontWeight: FontWeight.w800))
                    ])),
                CouponStatusBadge(status: coupon.status)
              ]),
              const SizedBox(height: 18),
              LayoutBuilder(builder: (context, constraints) {
                final width = constraints.maxWidth >= 560
                    ? (constraints.maxWidth - 12) / 2
                    : constraints.maxWidth;
                return Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: fields
                        .map((field) => SizedBox(
                            width: field.$1 == 'Observación' ||
                                    constraints.maxWidth < 560
                                ? constraints.maxWidth
                                : width,
                            child: Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                    color: const Color(0xFFFFF8F4),
                                    border: Border.all(color: Colors.black12),
                                    borderRadius: BorderRadius.circular(10)),
                                child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(field.$1,
                                          style: const TextStyle(
                                              color: Colors.black54,
                                              fontSize: 12)),
                                      const SizedBox(height: 5),
                                      SelectableText(field.$2,
                                          style: const TextStyle(
                                              fontWeight: FontWeight.w700))
                                    ]))))
                        .toList());
              }),
              const SizedBox(height: 18),
              Wrap(spacing: 10, runSpacing: 10, children: [
                ElevatedButton(
                    onPressed: actionsEnabled ? onActivate : null,
                    child: const Text('Activar cupón')),
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF171717)),
                    onPressed: actionsEnabled ? onDeactivate : null,
                    child: const Text('Inactivar cupón'))
              ]),
              JsonResponsePanel(json: coupon.rawJson),
            ])));
  }
}

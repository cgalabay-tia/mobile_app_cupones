import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/coupon_action_log.dart';

class CouponAuditSection extends StatelessWidget {
  const CouponAuditSection({required this.actions, super.key});
  final List<CouponActionLog> actions;
  @override
  Widget build(BuildContext context) => Card(
      child: Padding(
          padding: const EdgeInsets.all(18),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Últimas acciones',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 17)),
            if (actions.isEmpty)
              const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Text('No hay acciones registradas.',
                      style: TextStyle(color: Colors.black54)))
            else
              ...actions.map((item) => Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(top: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                      color: const Color(0xFFFFF8F4),
                      border: Border.all(color: Colors.black12),
                      borderRadius: BorderRadius.circular(10)),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                            DateFormat('dd/MM/yyyy, HH:mm')
                                .format(item.timestamp.toLocal()),
                            style: const TextStyle(
                                color: Colors.black54, fontSize: 12)),
                        const SizedBox(height: 6),
                        Text('Cupón: ${item.coupon}'),
                        Text('Acción: ${item.action}',
                            style:
                                const TextStyle(fontWeight: FontWeight.w700)),
                        Text('Motivo: ${item.reason}')
                      ]))),
          ])));
}

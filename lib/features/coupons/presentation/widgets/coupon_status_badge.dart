import 'package:flutter/material.dart';

class CouponStatusBadge extends StatelessWidget {
  const CouponStatusBadge({required this.status, super.key});
  final String status;
  @override
  Widget build(BuildContext context) {
    final normalized = status.trim().toUpperCase();
    final known = const [
      'DISPONIBLE',
      'NO DISPONIBLE',
      'REDIMIDO',
      'UTILIZADO',
      'INACTIVO'
    ].contains(normalized);
    final label = known ? normalized : 'DESCONOCIDO';
    final color = switch (label) {
      'DISPONIBLE' => Colors.green.shade700,
      'NO DISPONIBLE' => Colors.red.shade700,
      'REDIMIDO' || 'UTILIZADO' => Colors.orange.shade800,
      'INACTIVO' => Colors.grey.shade900,
      _ => Colors.grey.shade700,
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
          color: color.withValues(alpha: .13),
          borderRadius: BorderRadius.circular(10)),
      child: Text(label,
          style: TextStyle(
              color: color, fontWeight: FontWeight.w800, fontSize: 12)),
    );
  }
}

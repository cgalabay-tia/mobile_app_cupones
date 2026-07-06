import 'package:flutter/material.dart';

class CouponHistorySection extends StatelessWidget {
  const CouponHistorySection(
      {required this.history,
      required this.enabled,
      required this.onSelect,
      required this.onClear,
      super.key});
  final List<String> history;
  final bool enabled;
  final ValueChanged<String> onSelect;
  final VoidCallback onClear;
  @override
  Widget build(BuildContext context) => Card(
      child: Padding(
          padding: const EdgeInsets.all(18),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const Expanded(
                  child: Text('Últimas consultas',
                      style: TextStyle(
                          fontWeight: FontWeight.w800, fontSize: 17))),
              TextButton(
                  onPressed: history.isEmpty || !enabled ? null : onClear,
                  child: const Text('Limpiar historial'))
            ]),
            if (history.isEmpty)
              const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Text('No hay consultas recientes.',
                      style: TextStyle(color: Colors.black54)))
            else
              ...history.map((coupon) => Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: ListTile(
                      enabled: enabled,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                      tileColor: const Color(0xFFFFF8F4),
                      title: Text(coupon),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => onSelect(coupon)))),
          ])));
}

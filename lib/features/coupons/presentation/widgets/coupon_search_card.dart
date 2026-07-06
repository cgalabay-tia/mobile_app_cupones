import 'package:flutter/material.dart';
import '../../../../core/config/app_config.dart';
import 'message_banner.dart';

class CouponSearchCard extends StatelessWidget {
  const CouponSearchCard(
      {required this.controller,
      required this.isLoading,
      required this.onSearch,
      required this.onLoadTestCoupon,
      required this.message,
      required this.messageType,
      super.key});
  final TextEditingController controller;
  final bool isLoading;
  final VoidCallback onSearch, onLoadTestCoupon;
  final String? message;
  final MessageType messageType;
  @override
  Widget build(BuildContext context) => Card(
        clipBehavior: Clip.antiAlias,
        child: Column(children: [
          Container(height: 5, color: const Color(0xFFEE1B24)),
          Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 10),
                              decoration: BoxDecoration(
                                  color: const Color(0xFFEE1B24),
                                  borderRadius: BorderRadius.circular(8)),
                              child: const Text('TIA',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w900,
                                      fontStyle: FontStyle.italic,
                                      fontSize: 20))),
                          const SizedBox(width: 12),
                          const Expanded(
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                Text('GESTIÓN DE CUPONES',
                                    style: TextStyle(
                                        color: Color(0xFFC90012),
                                        fontWeight: FontWeight.w800,
                                        fontSize: 11,
                                        letterSpacing: 1.1)),
                                Text('Consulta de Cupones',
                                    style: TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.w800)),
                                Text(
                                    'Verifica el estado del cupón, activa o inactiva valores desde la red interna.',
                                    style: TextStyle(color: Colors.black54)),
                              ])),
                        ]),
                    const SizedBox(height: 20),
                    TextField(
                        controller: controller,
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.search,
                        enabled: !isLoading,
                        onSubmitted: (_) => onSearch(),
                        decoration: const InputDecoration(
                            labelText: 'Número de cupón',
                            hintText: AppConfig.testCoupon)),
                    const SizedBox(height: 12),
                    Row(children: [
                      Expanded(
                          child: ElevatedButton(
                              onPressed: isLoading ? null : onSearch,
                              child: Text(
                                  isLoading ? 'Consultando...' : 'Consultar'))),
                      const SizedBox(width: 8),
                      TextButton(
                          onPressed: isLoading ? null : onLoadTestCoupon,
                          child: const Text('Usar cupón de prueba')),
                    ]),
                    MessageBanner(message: message, type: messageType),
                  ])),
        ]),
      );
}

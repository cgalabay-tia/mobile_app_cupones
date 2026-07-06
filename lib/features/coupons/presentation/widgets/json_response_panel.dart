import 'dart:convert';
import 'package:flutter/material.dart';

class JsonResponsePanel extends StatelessWidget {
  const JsonResponsePanel({required this.json, super.key});
  final Map<String, dynamic> json;
  @override
  Widget build(BuildContext context) => ExpansionTile(
        tilePadding: EdgeInsets.zero,
        title: const Text('Ver JSON completo'),
        children: [
          Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                  color: const Color(0xFF171717),
                  borderRadius: BorderRadius.circular(10)),
              child: SelectableText(
                  const JsonEncoder.withIndent('  ').convert(json),
                  style: const TextStyle(
                      color: Colors.white,
                      fontFamily: 'monospace',
                      fontSize: 12)))
        ],
      );
}

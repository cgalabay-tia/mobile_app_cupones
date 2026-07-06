import 'package:flutter/material.dart';

class CouponActionSheet extends StatefulWidget {
  const CouponActionSheet(
      {required this.activate, required this.onConfirm, super.key});
  final bool activate;
  final Future<bool> Function(String reason) onConfirm;
  @override
  State<CouponActionSheet> createState() => _CouponActionSheetState();
}

class _CouponActionSheetState extends State<CouponActionSheet> {
  final _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _submitting = false;
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate() || _submitting) return;
    setState(() => _submitting = true);
    final success = await widget.onConfirm(_controller.text.trim());
    if (mounted && success) Navigator.pop(context);
    if (mounted) setState(() => _submitting = false);
  }

  @override
  Widget build(BuildContext context) => SafeArea(
          child: Padding(
        padding: EdgeInsets.fromLTRB(
            20, 20, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
        child: Form(
            key: _formKey,
            child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(widget.activate ? 'Activar cupón' : 'Inactivar cupón',
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 8),
                  const Text('Ingrese el motivo obligatorio para esta acción.'),
                  const SizedBox(height: 16),
                  TextFormField(
                      controller: _controller,
                      autofocus: true,
                      enabled: !_submitting,
                      minLines: 3,
                      maxLines: 5,
                      decoration: const InputDecoration(
                          labelText: 'Motivo',
                          hintText: 'Corrección operativa'),
                      validator: (value) => (value?.trim().length ?? 0) < 3
                          ? 'El motivo debe tener al menos 3 caracteres.'
                          : null),
                  const SizedBox(height: 16),
                  ElevatedButton(
                      onPressed: _submitting ? null : _submit,
                      child: Text(_submitting ? 'Procesando...' : 'Confirmar')),
                  TextButton(
                      onPressed:
                          _submitting ? null : () => Navigator.pop(context),
                      child: const Text('Cancelar')),
                ])),
      ));
}

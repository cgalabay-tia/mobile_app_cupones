import 'package:flutter/material.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/storage/local_history_service.dart';
import '../../data/coupon_repository.dart';
import '../../models/coupon_action_log.dart';
import '../../models/coupon_response.dart';
import '../widgets/coupon_action_sheet.dart';
import '../widgets/coupon_audit_section.dart';
import '../widgets/coupon_history_section.dart';
import '../widgets/coupon_result_card.dart';
import '../widgets/coupon_search_card.dart';
import '../widgets/message_banner.dart';

class CouponHomeScreen extends StatefulWidget {
  const CouponHomeScreen({super.key});

  @override
  State<CouponHomeScreen> createState() => _CouponHomeScreenState();
}

class _CouponHomeScreenState extends State<CouponHomeScreen> {
  final couponController = TextEditingController();
  final _repository = CouponRepository();
  final _storage = LocalHistoryService();

  CouponResponse? currentCoupon;

  bool isLoading = false;
  bool isSubmittingAction = false;

  String? message;
  MessageType messageType = MessageType.success;

  List<String> history = [];
  List<CouponActionLog> actionLogs = [];

  @override
  void initState() {
    super.initState();
    _loadLocalData();
  }

  @override
  void dispose() {
    couponController.dispose();
    super.dispose();
  }

  Future<void> _loadLocalData() async {
    final values = await Future.wait([
      _storage.getHistory(),
      _storage.getActions(),
    ]);

    if (!mounted) return;

    setState(() {
      history = values[0] as List<String>;
      actionLogs = values[1] as List<CouponActionLog>;
    });
  }

  void _show(String text, MessageType type) {
    if (!mounted) return;

    setState(() {
      message = text;
      messageType = type;
    });
  }

  Future<void> _checkCoupon({
    String? coupon,
    bool updateHistory = true,
  }) async {
    if (isLoading || isSubmittingAction) return;

    final value = (coupon ?? couponController.text).trim();

    if (value.isEmpty) {
      _show('Ingrese un número de cupón válido.', MessageType.error);
      return;
    }

    couponController.text = value;

    setState(() {
      isLoading = true;
      message = 'Consultando cupón...';
      messageType = MessageType.loading;
    });

    try {
      final result = await _repository.checkCoupon(value);

      var nextHistory = history;
      if (updateHistory) {
        nextHistory = await _storage.saveQuery(value);
      }

      if (!mounted) return;

      setState(() {
        currentCoupon = result;
        history = nextHistory;
        message = 'Cupón consultado correctamente.';
        messageType = MessageType.success;
      });
    } on ApiException catch (error) {
      _show(error.message, MessageType.error);
    } catch (_) {
      _show('Ocurrió un error inesperado.', MessageType.error);
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  void _openAction(bool activate) {
    if (currentCoupon == null) {
      _show(
        'Primero consulte un cupón para ejecutar una acción.',
        MessageType.error,
      );
      return;
    }

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) {
        return CouponActionSheet(
          activate: activate,
          onConfirm: (reason) => _submitAction(activate, reason),
        );
      },
    );
  }

  Future<bool> _submitAction(bool activate, String reason) async {
    final coupon = currentCoupon?.couponNumber;

    if (coupon == null || isSubmittingAction) return false;

    setState(() {
      isSubmittingAction = true;
      message = 'Procesando acción...';
      messageType = MessageType.loading;
    });

    try {
      if (activate) {
        await _repository.activateCoupon(coupon, reason);
      } else {
        await _repository.deactivateCoupon(coupon, reason);
      }

      final logs = await _storage.saveAction(
        CouponActionLog(
          coupon: coupon,
          action: activate ? 'ACTIVADO' : 'INACTIVADO',
          reason: reason,
          timestamp: DateTime.now(),
        ),
      );

      if (!mounted) return false;

      setState(() {
        actionLogs = logs;
        message = activate
            ? 'El cupón fue activado correctamente.'
            : 'El cupón fue inactivado correctamente.';
        messageType = MessageType.success;
        isSubmittingAction = false;
      });

      Navigator.pop(context);

      await _checkCoupon(
        coupon: coupon,
        updateHistory: false,
      );

      return false;
    } on ApiException catch (error) {
      _show(error.message, MessageType.error);
    } catch (_) {
      _show('Ocurrió un error inesperado.', MessageType.error);
    } finally {
      if (mounted) {
        setState(() {
          isSubmittingAction = false;
        });
      }
    }

    return false;
  }

  Future<void> _clearHistory() async {
    await _storage.clearHistory();

    if (!mounted) return;

    setState(() {
      history = [];
      message = 'Historial limpio.';
      messageType = MessageType.success;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: currentCoupon == null
              ? _loadLocalData
              : () => _checkCoupon(
                    coupon: currentCoupon!.couponNumber,
                    updateHistory: false,
                  ),
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.all(14),
                sliver: SliverToBoxAdapter(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1100),
                      child: Column(
                        children: [
                          CouponSearchCard(
                            controller: couponController,
                            isLoading: isLoading,
                            onSearch: _checkCoupon,
                            onLoadTestCoupon: () {
                              couponController.text = AppConfig.testCoupon;
                              _checkCoupon();
                            },
                            message: message,
                            messageType: messageType,
                          ),
                          if (currentCoupon != null) ...[
                            const SizedBox(height: 14),
                            CouponResultCard(
                              coupon: currentCoupon!,
                              actionsEnabled: !isLoading && !isSubmittingAction,
                              onActivate: () => _openAction(true),
                              onDeactivate: () => _openAction(false),
                            ),
                          ],
                          const SizedBox(height: 14),
                          LayoutBuilder(
                            builder: (context, constraints) {
                              if (constraints.maxWidth >= 760) {
                                return Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: CouponHistorySection(
                                        history: history,
                                        enabled:
                                            !isLoading && !isSubmittingAction,
                                        onSelect: (value) => _checkCoupon(
                                          coupon: value,
                                          updateHistory: false,
                                        ),
                                        onClear: _clearHistory,
                                      ),
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: CouponAuditSection(
                                        actions: actionLogs,
                                      ),
                                    ),
                                  ],
                                );
                              }

                              return Column(
                                children: [
                                  CouponHistorySection(
                                    history: history,
                                    enabled: !isLoading && !isSubmittingAction,
                                    onSelect: (value) => _checkCoupon(
                                      coupon: value,
                                      updateHistory: false,
                                    ),
                                    onClear: _clearHistory,
                                  ),
                                  const SizedBox(height: 14),
                                  CouponAuditSection(
                                    actions: actionLogs,
                                  ),
                                ],
                              );
                            },
                          ),
                          const SizedBox(height: 20),
                          const Text(
                            'GDN TECH',
                            style: TextStyle(
                              color: Colors.black45,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 10),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

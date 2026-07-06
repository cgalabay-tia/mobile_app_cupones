class CouponActionLog {
  const CouponActionLog(
      {required this.coupon,
      required this.action,
      required this.reason,
      required this.timestamp});
  final String coupon, action, reason;
  final DateTime timestamp;
  Map<String, dynamic> toJson() => {
        'coupon': coupon,
        'action': action,
        'reason': reason,
        'timestamp': timestamp.toIso8601String()
      };
  factory CouponActionLog.fromJson(Map<String, dynamic> json) =>
      CouponActionLog(
        coupon: json['coupon']?.toString() ?? '-',
        action: json['action']?.toString() ?? '-',
        reason: json['reason']?.toString() ?? '-',
        timestamp: DateTime.tryParse(json['timestamp']?.toString() ?? '') ??
            DateTime.now(),
      );
}

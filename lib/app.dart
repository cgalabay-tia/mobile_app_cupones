import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/coupons/presentation/screens/coupon_home_screen.dart';

class CouponApp extends StatelessWidget {
  const CouponApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Consulta de Cupones',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const CouponHomeScreen(),
    );
  }
}

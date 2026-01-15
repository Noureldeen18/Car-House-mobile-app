import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primaryBlue = Color(0xFF0A3D62); // Navy Blue
  static const Color secondaryOrange = Color(0xFFF76C2F); // Bright Orange
  static const Color accentGray = Color(0xFF4A4A4A); // Steel Gray

  // Background Colors
  static const Color backgroundLight = Color(0xFFF2F2F2);
  static const Color white = Color(0xFFFFFFFF);
  static const Color scaffoldBackground = Color(0xFFF8F9FA);

  // Text Colors
  static const Color textBlack = Color(0xFF000000);
  static const Color textDarkGray = Color(0xFF555555);
  static const Color textLightGray = Color(0xFF999999);

  // Status Colors (as per documentation)
  static const Color successGreen = Color(0xFF27AE60);
  static const Color errorRed = Color(0xFFE74C3C);
  static const Color warningOrange = Color(0xFFF39C12);
  static const Color infoBlue = Color(0xFF3498DB);

  // Dark Theme Colors
  static const Color darkPrimary = Color(0xFF1A1A1A);
  static const Color darkSecondary = Color(0xFF252525);

  // Additional Colors
  static const Color shadow = Color(0x1A000000);
  static const Color divider = Color(0xFFE0E0E0);
  static const Color disabled = Color(0xFFBDBDBD);

  // Order Status Colors
  static Color getOrderStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return warningOrange;
      case 'processing':
        return infoBlue;
      case 'shipped':
        return const Color(0xFF9B59B6); // Purple
      case 'delivered':
        return successGreen;
      case 'cancelled':
        return errorRed;
      case 'refunded':
        return accentGray;
      default:
        return accentGray;
    }
  }

  // Booking Status Colors
  static Color getBookingStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'scheduled':
        return infoBlue;
      case 'pending':
        return warningOrange;
      case 'completed':
        return successGreen;
      case 'cancelled':
        return errorRed;
      default:
        return accentGray;
    }
  }
}

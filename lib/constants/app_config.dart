/// App configuration constants as per MOBILE_APP_FEATURES.md
class AppConfig {
  // Store Information
  static const String storeName = 'Car House';
  static const String currency = 'EGP';

  // Tax Configuration
  static const double taxRate = 0.14; // 14% VAT

  // Pagination
  static const int itemsPerPage = 12;

  // Validation
  static const int minPasswordLength = 6;

  // Stock
  static const int lowStockThreshold = 5;

  // Cart storage key (for local caching)
  static const String cartStorageKey = 'carhouse_cart';
  static const String favoritesCacheKey = 'carhouse_favorites_cache';

  // Deep Linking URLs
  static const String productDeepLink = 'carhouse://product/';
  static const String categoryDeepLink = 'carhouse://category/';
  static const String orderDeepLink = 'carhouse://order/';

  // API Timeouts
  static const Duration apiTimeout = Duration(seconds: 30);

  // Car Makes for Service Booking
  static const List<String> carMakes = [
    'Toyota',
    'Honda',
    'Nissan',
    'Hyundai',
    'Kia',
    'Chevrolet',
    'Ford',
    'BMW',
    'Mercedes-Benz',
    'Volkswagen',
    'Mazda',
    'Mitsubishi',
    'Suzuki',
    'Peugeot',
    'Fiat',
    'Other',
  ];

  // Get years list for vehicle selection (last 30 years)
  static List<String> get vehicleYears {
    final currentYear = DateTime.now().year;
    return List.generate(30, (index) => (currentYear - index).toString());
  }

  // Order Statuses
  static const Map<String, String> orderStatuses = {
    'pending': 'New order, awaiting processing',
    'processing': 'Being prepared',
    'shipped': 'In transit',
    'delivered': 'Successfully delivered',
    'cancelled': 'Order cancelled',
    'refunded': 'Payment refunded',
  };

  // Booking Statuses
  static const Map<String, String> bookingStatuses = {
    'scheduled': 'Appointment confirmed',
    'pending': 'Awaiting confirmation',
    'completed': 'Service finished',
    'cancelled': 'Booking cancelled',
  };

  // Format currency
  static String formatCurrency(double amount) {
    return '${amount.toStringAsFixed(2)} $currency';
  }

  // Format currency without decimals
  static String formatCurrencyShort(double amount) {
    return '${amount.toStringAsFixed(0)} $currency';
  }
}

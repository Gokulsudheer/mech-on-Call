class AppUtils {
  AppUtils._();

  static String formatCurrency(String amount) {
    return amount;
  }

  static String getTimeGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }
}

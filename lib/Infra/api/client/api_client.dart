class ApiClient {
  ApiClient._();

  static const String baseUrl = 'https://api.mechoncall.com';

  static const Duration timeout = Duration(seconds: 30);

  static Map<String, String> get headers => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };
}

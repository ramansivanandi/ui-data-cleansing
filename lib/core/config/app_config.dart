class AppConfig {
  // Android emulator: use 'http://10.0.2.2:8080' | iOS / desktop: 'http://localhost:8080'
  static const String baseUrl = 'http://localhost:8081';

  static const String apiV1 = '$baseUrl/api/v1';

  // Demo customer — matches the seed row in the database
  static const String defaultCustomerId = 'CUST001';

  // Fallback mobile used when the account form mobile field is empty
  static const String defaultMobile = '97412345678';
}

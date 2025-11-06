class AppConfig {
  final String appName;
  final String flavor;
  final String apiUrl;
  final String environment;

  const AppConfig({
    required this.appName,
    required this.flavor,
    required this.apiUrl,
    required this.environment,
  });
}
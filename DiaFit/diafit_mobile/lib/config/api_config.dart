class ApiConfig {
  static const String _rawBaseUrl = String.fromEnvironment(
    'API_URL',
    defaultValue: 'http://localhost:5103/api',
  );

  static String get baseUrl {
    final trimmed = _rawBaseUrl.endsWith('/')
        ? _rawBaseUrl.substring(0, _rawBaseUrl.length - 1)
        : _rawBaseUrl;
    return trimmed.endsWith('/api') ? trimmed : '$trimmed/api';
  }
}

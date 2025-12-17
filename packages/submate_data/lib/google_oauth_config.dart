class GoogleOAuthConfig {
  final String webClientId;
  final String iosClientId;
  final String? androidClientId;

  const GoogleOAuthConfig({
    required this.webClientId,
    required this.iosClientId,
    this.androidClientId,
  });
}

abstract final class AppConfig {
  static const googleAirQualityApiKey = String.fromEnvironment(
    'GOOGLE_AIR_QUALITY_API_KEY',
  );
  static const openAiApiKey = String.fromEnvironment('OPENAI_API_KEY');

  static bool get hasGoogleAirQualityApiKey =>
      googleAirQualityApiKey.isNotEmpty;
  static bool get hasOpenAiApiKey => openAiApiKey.isNotEmpty;
}

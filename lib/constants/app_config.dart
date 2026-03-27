class AppConfig {
  static const String appName = '忘了吗';

  static const String baseUrl = 'run.assurecam.ai:8009';

  static const Duration imageCacheMaxAge = Duration(hours: 12);

  static const double appBarHeight = 116.0;
  static const double showScrollToTopThreshold = 100.0;
  static const double maxPaddingTop = 44.0;

  static const Duration requestNetworkConnectTimeout = Duration(minutes: 1);
  static const Duration requestNetworkReceiveTimeout = Duration(minutes: 1);
  static const int tokenExpLimit = 86400000;

  static const devImageKitBaseUrl =
      'https://ik.imagekit.io/5ge2obncey/wiz-blob-nonprod';

  static const devS3BaseUrl = 'https://blob.wizbackstage.com';
  static const prodS3BaseUrl = 'https://blob.wizlah.com';
}

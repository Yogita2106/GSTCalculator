import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdHelper {
  // ✅ Your real AdMob IDs
  static const String _realBannerAdUnitId =
      'ca-app-pub-3325072669237958/8948732985';

  // ✅ Google ka official test banner ID (sirf development ke liye)
  static const String _testBannerAdUnitId =
      'ca-app-pub-3930491952/6300978111';

  // 👇 Development me TRUE, Play Store upload se pehle FALSE karo
  static const bool _isTestMode = true;

  static String get bannerAdUnitId =>
      _isTestMode ? _testBannerAdUnitId : _realBannerAdUnitId;

  static BannerAd createBanner({required BannerAdListener listener}) {
    return BannerAd(
      adUnitId: bannerAdUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: listener,
    );
  }
}

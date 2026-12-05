import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

/// Modular Ad Integration (Post-Launch Ready).
/// Replace placeholder Unit IDs with live Google AdMob Unit IDs without rewriting screens.
class AdService {
  static const String rewardedQuizAdUnitId = kDebugMode
      ? 'ca-app-pub-3940256099942544/5224354917'
      : 'ca-app-pub-XXXXXXXXXXXXXXXX/QUIZ_REWARD_10';

  RewardedAd? _rewardedAd;

  Future<void> initialize() async {
    await MobileAds.instance.initialize();
    loadRewardedAd();
  }

  void loadRewardedAd() {
    RewardedAd.load(
      adUnitId: rewardedQuizAdUnitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) => _rewardedAd = ad,
        onAdFailedToLoad: (_) => _rewardedAd = null,
      ),
    );
  }

  /// Triggered immediately whenever a student selects the RIGHT answer on a quiz question.
  Future<void> triggerRewardedQuizAd({required VoidCallback onRewardEarned}) async {
    if (_rewardedAd != null) {
      _rewardedAd!.fullScreenContentCallback = FullScreenContentCallback(
        onAdDismissedFullScreenContent: (ad) {
          ad.dispose();
          loadRewardedAd();
        },
        onAdFailedToShowFullScreenContent: (ad, _) {
          ad.dispose();
          loadRewardedAd();
        },
      );
      await _rewardedAd!.show(onUserEarnedReward: (_, __) => onRewardEarned());
      _rewardedAd = null;
    } else {
      onRewardEarned();
      loadRewardedAd();
    }
  }
}

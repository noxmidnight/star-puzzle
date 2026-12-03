/// Stub interface for future AdMob wiring.
/// v0.1 ships with a no-op implementation — no forced ads mid-play.
abstract class AdService {
  Future<void> init();

  /// Rewarded ad that would grant a hint. Returns true if reward earned.
  Future<bool> showRewardedHint();

  /// Future IAP / rewarded unlock for remove-ads.
  Future<bool> showRemoveAdsOffer();

  bool get adsRemoved;
}

class NoOpAdService implements AdService {
  bool _adsRemoved = false;

  @override
  Future<void> init() async {}

  @override
  Future<bool> showRewardedHint() async {
    // Stub: pretend reward granted so UI can be wired later.
    return false;
  }

  @override
  Future<bool> showRemoveAdsOffer() async {
    return false;
  }

  @override
  bool get adsRemoved => _adsRemoved;

  /// Test / debug helper.
  void debugSetAdsRemoved(bool value) => _adsRemoved = value;
}

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class InterstitialAdManager {
  InterstitialAd? _interstitialAd;
  bool _isLoaded = false;
  // Test ID. Ganti dengan ID asli saat rilis.
  final String adUnitId = Platform.isAndroid
      ? 'ca-app-pub-3940256099942544/1033173712'
      : 'ca-app-pub-3940256099942544/4411468910';

  void loadAd() {
    InterstitialAd.load(
      adUnitId: adUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
          _isLoaded = true;
        },
        onAdFailedToLoad: (error) {
          _isLoaded = false;
          debugPrint('Interstitial gagal dimuat: $error');
        },
      ),
    );
  }

  void showAd() {
    if (_interstitialAd == null || !_isLoaded) {
      debugPrint('Iklan belum siap');
      return;
    }

    _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (ad) {
        debugPrint('Iklan ditampilkan');
      },
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        loadAd(); // siapkan iklan berikutnya
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        loadAd();
      },
    );

    _interstitialAd!.show();
    _interstitialAd = null;
    _isLoaded = false;
  }

  void dispose() {
    _interstitialAd?.dispose();
  }
}

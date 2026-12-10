import 'package:flutter/material.dart';

import 'banner_ad_widget.dart';
import 'interstitial_ad_manager.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final InterstitialAdManager _adManager = InterstitialAdManager();

  @override
  void initState() {
    super.initState();
    _adManager.loadAd();
  }

  @override
  void dispose() {
    _adManager.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Center(child: BannerAdWidget()),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => _adManager.showAd(),
            child: const Text('Tampilkan Iklan Layar Penuh'),
          ),
        ],
      ),
    );
  }
}

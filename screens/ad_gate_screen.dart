import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../core/theme/app_colors.dart';

class AdGateScreen extends StatefulWidget {
  const AdGateScreen({super.key, required this.next});
  final WidgetBuilder next;

  @override
  State<AdGateScreen> createState() => _AdGateScreenState();
}

class _AdGateScreenState extends State<AdGateScreen> {
  RewardedAd? _ad;
  bool _loaded = false;
  int _countdown = 5;          // skip unlocks after 5s
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_countdown > 0) setState(() => _countdown--);
      else { t.cancel(); setState(() => _loaded = true); }
    });
    _load();
  }

  void _load() {
    RewardedAd.load(
      adUnitId: 'ca-app-pub-3940256099942544/5224354917', // test ID
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) => _ad = ad,
        onAdFailedToLoad: (_) {}, // countdown path still proceeds
      ),
    );
  }

  @override
  void dispose() { _timer?.cancel(); _ad?.dispose(); super.dispose(); }

  void _proceed() {
    _ad?.show(onUserEarnedReward: (_, __) {});
    Navigator.of(context).pushReplacement(
        PageRouteBuilder(pageBuilder: (_, __, ___) => widget.next(context)));
  }

  @override
  Widget build(BuildContext context) {
    final canSkip = _countdown <= 0;
    return Scaffold(
      backgroundColor: AppColors.navyPrimary,
      body: SafeArea(
        child: Column(children
body: Column(
children: [const Spacer(),Container(width: 120, height: 120,
decoration: BoxDecoration(color: Colors.white.withOpacity(0.08),
borderRadius: BorderRadius.circular(24),
),
child: const Icon(Icons.campaign_rounded,
color: AppColors.focusMint, size: 56),
),
const SizedBox(height: 24),
const Text('Emergency stop requested',
style: TextStyle(
color: Colors.white, fontSize: 20,
fontWeight: FontWeight.w900)),
const SizedBox(height: 8),
Text(canSkip? 'Watch the ad to continue to the exit code': 'Skip unlocks in $_countdown…',
style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 14),),
const Spacer(),
Padding(padding: const EdgeInsets.all(20),
child: SizedBox(width: double.infinity, height: 56,
child: FilledButton(style: FilledButton.styleFrom(backgroundColor: canSkip? AppColors.focusMint: AppColors.focusMint.withOpacity(0.3),
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
),
onPressed: canSkip ? _proceed : null,
child: Text(canSkip ? 'Continue' : 'Please wait ($_countdown)',
style: const TextStyle(color: AppColors.navyPrimary,
fontWeight: FontWeight.w900, fontSize: 16),
),
),
),
),
],
),
),
),
);
}
}

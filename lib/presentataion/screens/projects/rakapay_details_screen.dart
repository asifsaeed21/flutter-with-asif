import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:video_player/video_player.dart';

class RakapayDetailsScreen extends StatefulWidget {
  const RakapayDetailsScreen({super.key});

  @override
  State<RakapayDetailsScreen> createState() => _RakapayDetailsScreenState();
}

class _RakapayDetailsScreenState extends State<RakapayDetailsScreen> {
  late final PageController _pageController;
  late final VideoPlayerController _videoController;
  int _currentPage = 0;
  late final List<String> _imagePaths;
  bool _isVideoReady = false;

  @override
  void initState() {
    super.initState();
    _imagePaths = [
      'assets/images/raka_pay_app/raka_pay_app_page_1.jpg',
      'assets/images/raka_pay_app/raka_pay_app_page_2.jpg',
      'assets/images/raka_pay_app/raka_pay_app_page_3.jpg',
      'assets/images/raka_pay_app/raka_pay_app_page_4.jpg',
      'assets/images/raka_pay_app/raka_pay_app_page_5.jpg',
      'assets/images/raka_pay_app/raka_pay_app_page_6.jpg',
      'assets/images/raka_pay_app/raka_pay_app_page_7.jpg',
      'assets/images/raka_pay_app/raka_pay_app_page_8.jpg',
      'assets/images/raka_pay_app/raka_pay_app_page_9.jpg',
    ];
    _pageController = PageController(viewportFraction: 0.9);
    _startAutoScroll();

    _videoController = VideoPlayerController.asset('assets/videos/rakapay_app.mp4')
      ..setLooping(true)
      ..initialize().then((_) {
        if (!mounted) return;
        setState(() => _isVideoReady = true);
        _videoController
          ..setVolume(0)
          ..play();
      });
  }

  void _startAutoScroll() async {
    await Future<void>.delayed(2.seconds);
    while (mounted) {
      await Future<void>.delayed(2500.ms);
      if (!mounted) break;
      setState(() {
        _currentPage = (_currentPage + 1) % _imagePaths.length;
      });
      _pageController.animateToPage(
        _currentPage,
        duration: 420.ms,
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _videoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final screenWidth = MediaQuery.of(context).size.width;
    final aspectRatio = _isVideoReady ? _videoController.value.aspectRatio : (16 / 9);
    final double videoHeight = (screenWidth / aspectRatio).clamp(180.0, 360.0);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Rakapay App'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () {
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            } else {
              context.go('/projects');
            }
          },
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          // Attractive details card
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                colors: [
                  color.primary.withOpacity(0.10),
                  color.secondary.withOpacity(0.08),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              border: Border.all(color: color.outline.withOpacity(0.12)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.public_rounded, size: 18, color: color.primary),
                    const SizedBox(width: 6),
                    Text('Client: South Africa', style: text.labelLarge?.copyWith(fontWeight: FontWeight.w800)),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                      decoration: BoxDecoration(
                        color: color.primary.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: color.primary.withOpacity(0.28)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.timer_rounded, size: 14, color: color.primary),
                          const SizedBox(width: 4),
                          Text('2 months', style: text.labelSmall?.copyWith(fontWeight: FontWeight.w800)),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _detailChip(context, Icons.payments_rounded, 'Payment integration'),
                    _detailChip(context, Icons.translate_rounded, 'Multi‑language'),
                    _detailChip(context, Icons.dashboard_customize_rounded, '3 user dashboards'),
                    _detailChip(context, Icons.admin_panel_settings_rounded, 'Admin web dashboard'),
                    _detailChip(context, Icons.play_circle_filled_rounded, 'Play Store live'),
                    _detailChip(context, Icons.apple_rounded, 'Apple Store live'),
                    _detailChip(context, Icons.map_rounded, 'Google Maps'),
                    _detailChip(context, Icons.trending_up_rounded, 'Top revenue project'),
                  ],
                ).animate().fadeIn().moveY(begin: 8, end: 0),
              ],
            ),
          ).animate().fadeIn(duration: 300.ms).moveY(begin: 10, end: 0),

          const SizedBox(height: 12),

          // Auto-scrolling images carousel (moved below details)
          SizedBox(
            height: videoHeight,
            child: Stack(
              children: [
                PageView.builder(
                  controller: _pageController,
                  itemCount: _imagePaths.length,
                  itemBuilder: (context, index) {
                    final path = _imagePaths[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Center(
                              child: Image.asset(
                                path,
                                fit: BoxFit.contain,
                              ),
                            )
                                .animate()
                                .fadeIn(duration: 400.ms)
                                .scale(begin: const Offset(0.98, 0.98), end: const Offset(1, 1)),
                            Positioned(
                              right: 8,
                              bottom: 8,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.35),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  '${index + 1}/${_imagePaths.length}',
                                  style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 8,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(_imagePaths.length, (i) {
                      final isActive = i == _currentPage;
                      return AnimatedContainer(
                        duration: 200.ms,
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        width: isActive ? 18 : 8,
                        height: 6,
                        decoration: BoxDecoration(
                          color: isActive ? color.primary : color.outlineVariant.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(999),
                        ),
                      );
                    }),
                  ),
                )
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Autoplay video section
          Container(
            height: videoHeight,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: color.outline.withOpacity(0.12)),
              color: Colors.black,
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (_isVideoReady)
                  Center(
                    child: AspectRatio(
                      aspectRatio: _videoController.value.aspectRatio,
                      child: VideoPlayer(_videoController),
                    ),
                  )
                else
                  Center(child: SizedBox(height: videoHeight, child: const CircularProgressIndicator(strokeWidth: 2))),
                Positioned(
                  right: 8,
                  bottom: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(_videoController.value.isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded, size: 16, color: Colors.white),
                        const SizedBox(width: 6),
                        Text('Demo', style: text.labelSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.w800)),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ).animate().fadeIn(duration: 300.ms).moveY(begin: 10, end: 0),
        ],
      ),
    );
  }
}



Widget _detailChip(BuildContext context, IconData icon, String label) {
  final color = Theme.of(context).colorScheme;
  final text = Theme.of(context).textTheme;
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      color: color.surface,
      border: Border.all(color: color.outline.withOpacity(0.12)),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: color.primary),
        const SizedBox(width: 6),
        Text(label, style: text.labelSmall?.copyWith(fontWeight: FontWeight.w700)),
      ],
    ),
  );
}

import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_with_asif/presentataion/widgets/app_nav_bar.dart';
import 'package:flutter_with_asif/core/constants/youtube_constants.dart';

class YouTubeScreen extends StatelessWidget {
  const YouTubeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    final youtubeVideos = YouTubeConstants.videos;
    final location = GoRouterState.of(context).uri.toString();

    return Scaffold(
      appBar: AppBar(
        title: const Text('YouTube Videos'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () {
            if (Navigator.of(context).canPop()) {
              context.pop();
            } else {
              context.go('/resources');
            }
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: CustomScrollView(
          slivers: [
            /// Story section
            SliverToBoxAdapter(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      color.primary.withOpacity(0.15),
                      color.primary.withOpacity(0.08),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: color.primary.withOpacity(0.3),
                    width: 1.2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: color.primary.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: color.primary,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: color.primary.withOpacity(0.3),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.emoji_events_rounded,
                            color: color.onPrimary,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'My Learning Journey',
                                style: text.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: color.primary,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'From Student to Professional',
                                style: text.labelMedium?.copyWith(
                                  color: color.onSurfaceVariant,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: color.surface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: color.outline.withOpacity(0.1),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        YouTubeConstants.personalStory,
                        style: text.bodySmall?.copyWith(
                          color: color.onSurface,
                          height: 1.45,
                          fontStyle: FontStyle.italic,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 16)),

            /// Header
            SliverToBoxAdapter(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      color.primary.withOpacity(0.1),
                      color.primary.withOpacity(0.05),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: color.primary.withOpacity(0.2),
                    width: 1,
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.ondemand_video_rounded,
                      size: 36,
                      color: color.primary,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Educational Videos',
                      style: text.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: color.primary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Tap any video card to watch on YouTube',
                      style: text.labelLarge?.copyWith(
                        color: color.onSurfaceVariant,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 16)),

            /// Video Grid
            SliverLayoutBuilder(
              builder: (context, constraints) {
                final double width = constraints.crossAxisExtent;
                final bool isWide = width >= 700;
                final int crossAxisCount = isWide ? 2 : 1;

                if (isWide) {
                  // For wide screens, use a custom grid with dynamic height
                  return SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final rowIndex = index ~/ crossAxisCount;
                        final colIndex = index % crossAxisCount;
                        
                        if (colIndex == 0) {
                          // Start of a new row
                          final rowVideos = youtubeVideos.skip(rowIndex * crossAxisCount).take(crossAxisCount).toList();
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: Row(
                              children: rowVideos.map((video) {
                                final videoIndex = rowIndex * crossAxisCount + rowVideos.indexOf(video);
                                return Expanded(
                                  child: Padding(
                                    padding: EdgeInsets.only(
                                      right: rowVideos.indexOf(video) < rowVideos.length - 1 ? 6 : 0,
                                    ),
                                    child: _YouTubeVideoCard(
                                      video: video,
                                      onTap: () => _openYouTubeVideo(video.url, context),
                                      index: videoIndex,
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          );
                        }
                        return null; // Only render the first column of each row
                      },
                      childCount: (youtubeVideos.length / crossAxisCount).ceil(),
                    ),
                  );
                } else {
                  // For narrow screens, use simple list
                  return SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final video = youtubeVideos[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: _YouTubeVideoCard(
                            video: video,
                            onTap: () => _openYouTubeVideo(video.url, context),
                            index: index,
                          ),
                        );
                      },
                      childCount: youtubeVideos.length,
                    ),
                  );
                }
              },
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 6)),
          ],
        ),
      ),
      bottomNavigationBar: AppNavBar(currentLocation: location),
    );
  }

  Future<void> _openYouTubeVideo(String url, BuildContext context) async {
    try {
      final uri = Uri.parse(url);
      final bool launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Could not open link'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Error opening link'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }
  }
}

/// =======================
/// Video Card Widget
/// =======================
class _YouTubeVideoCard extends StatelessWidget {
  final YouTubeVideo video;
  final VoidCallback onTap;
  final int index;

  const _YouTubeVideoCard({
    required this.video,
    required this.onTap,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final bool isPlaylist = video.url.contains('playlist?list=');

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: color.outline.withOpacity(0.08),
            width: 1,
          ),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              color.surface,
              color.primary.withOpacity(0.04),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: color.primary.withOpacity(0.10),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              /// top row
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          color.primary.withOpacity(0.12),
                          color.primary.withOpacity(0.06),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      video.icon,
                      color: color.primary,
                      size: 20,
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      if (isPlaylist)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: color.primary.withOpacity(0.10),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: color.primary.withOpacity(0.25),
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.queue_music,
                                  size: 14, color: color.primary),
                              const SizedBox(width: 4),
                              Text(
                                'Playlist',
                                style: text.labelSmall?.copyWith(
                                  color: color.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: color.primary,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: color.primary.withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.play_arrow,
                          color: color.onPrimary,
                          size: 16,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),

              /// Title
              Text(
                video.title,
                style: text.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: color.onSurface,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 3),

              /// Description
                Text(
                  video.description,
                  style: text.bodySmall?.copyWith(
                    color: color.onSurfaceVariant,
                    height: 1.2,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              const SizedBox(height: 2),

              /// YouTube indicator
              Row(
                children: [
                  Icon(Icons.ondemand_video_outlined,
                      size: 12, color: color.primary),
                  const SizedBox(width: 4),
                  Text(
                    'YouTube',
                    style: text.labelSmall?.copyWith(
                      color: color.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

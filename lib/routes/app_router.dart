import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_with_asif/presentataion/screens/screens.dart';
// Chapter 9 Details
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch9_maps_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch9_notifications_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch9_github_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch9_clean_architecture_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch9_advanced_routing_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch9_animations_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch9_security_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch9_performance_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch9_platform_integration_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch9_desktop_web_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch9_cicd_details.dart';
import 'package:flutter_with_asif/presentataion/screens/projects/projects_screen.dart';
import 'package:flutter_with_asif/presentataion/screens/projects/rakapay_details_screen.dart';
import 'package:flutter_with_asif/presentataion/screens/projects/guild_management_details_screen.dart';
import 'package:flutter_with_asif/presentataion/screens/projects/online_car_details_screen.dart';
import 'package:flutter_with_asif/presentataion/screens/resources/resources_screen.dart';
import 'package:flutter_with_asif/presentataion/screens/resources/official_links_screen.dart';
import 'package:flutter_with_asif/presentataion/screens/resources/youtube_screen.dart';
import 'package:flutter_with_asif/presentataion/screens/about/about_screen.dart';
import 'package:flutter_with_asif/presentataion/screens/community/community_screen.dart';
import 'package:flutter_with_asif/presentataion/screens/community/qa_screen.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/what_is_flutter_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/why_choose_flutter_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/setup_instructions_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/project_structure_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/hello_flutter_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/hot_reload_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/what_is_dart_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/variables_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/functions_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/oop_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/null_safety_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/dartpad_details.dart';
// Chapter 3 Details
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch3_stateless_stateful_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch3_widget_tree_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch3_core_widgets_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch3_general_widgets_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch3_scaffold_appbar_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch3_assets_images_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch3_layouts_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch3_materialapp_common_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch3_wrapping_widgets_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch3_container_multichild_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch3_suffix_icons_details.dart';
// Chapter 4 Details
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch4_layout_basics_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch4_important_widgets_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch4_spacing_widgets_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch4_widget_inspection_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch4_animations_styling_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch4_figma_to_flutter_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch4_layout_importance_details.dart';
// Chapter 5 Details
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch5_navigation_overview_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch5_navigator_basics_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch5_go_router_basics_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch5_go_router_advanced_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch5_passing_data_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch5_deep_links_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch5_bottom_navigation_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch5_transition_patterns_details.dart';
// Chapter 6 Details
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch6_overview_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch6_setstate_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch6_notifiers_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch6_inherited_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch6_provider_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch6_riverpod_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch6_bloc_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch6_redux_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch6_getx_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch6_mobx_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch6_streams_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch6_architecture_details.dart';
// Chapter 6 Deep-dives
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch6_riverpod_providers_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch6_riverpod_state_notifier_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch6_riverpod_async_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch6_provider_types_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch6_provider_selectors_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch6_getx_state_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch6_getx_di_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch6_getx_routing_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch6_bloc_compare_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch6_bloc_streams_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch6_bloc_testing_details.dart';
// Chapter 7 Details
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch7_overview_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch7_http_basics_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch7_json_parsing_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch7_models_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch7_repository_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch7_error_handling_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch7_auth_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch7_pagination_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch7_upload_download_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch7_offline_caching_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch7_reqres_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch7_postman_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch7_testing_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch7_json_serializable_details.dart';
// Chapter 8 Details
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch8_setup_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch8_auth_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch8_firestore_crud_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch8_queries_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch8_realtime_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch8_rules_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch8_preferences_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch8_architecture_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch8_firestores_vs_rtdb_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch8_storage_details.dart';
import 'package:flutter_with_asif/presentataion/screens/chapters/details/ch8_workflow_details.dart';

class AppRouter {
  AppRouter._();

  // Prevent tree shaking by keeping references to all screens
  static final List<Widget> _allScreens = [
    const SplashScreen(),
    const HomeScreen(),
    const ChaptersScreen(),
    const AboutScreen(),
    const ProjectsScreen(),
    const ResourcesScreen(),
    const CommunityScreen(),
  ];

  // Method to ensure screens are not tree-shaken
  static List<Widget> getAllScreens() => _allScreens;

  static GoRouter router = GoRouter(
    initialLocation: '/',
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text('Page not found: ${state.uri}'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.go('/home'),
              child: const Text('Go Home'),
            ),
          ],
        ),
      ),
    ),
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        name: 'splash',
        pageBuilder: (context, state) => const NoTransitionPage(child: SplashScreen()),
      ),
      GoRoute(
        path: '/home',
        name: 'home',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const HomeScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation.drive(CurveTween(curve: Curves.easeInOut)),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/learning',
        name: 'learning',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const ChaptersScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation.drive(CurveTween(curve: Curves.easeInOut)),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/projects',
        name: 'projects',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const ProjectsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation.drive(CurveTween(curve: Curves.easeInOut)),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/projects/rakapay',
        name: 'projectsRakapay',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const RakapayDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation.drive(CurveTween(curve: Curves.easeInOut)),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/projects/guild',
        name: 'projectsGuild',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const GuildManagementDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation.drive(CurveTween(curve: Curves.easeInOut)),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/projects/car',
        name: 'projectsCar',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const OnlineCarDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation.drive(CurveTween(curve: Curves.easeInOut)),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/resources',
        name: 'resources',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const ResourcesScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation.drive(CurveTween(curve: Curves.easeInOut)),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/resources/official-links',
        name: 'officialLinks',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const OfficialLinksScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation.drive(CurveTween(curve: Curves.easeInOut)),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/resources/youtube',
        name: 'youtube',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const YouTubeScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation.drive(CurveTween(curve: Curves.easeInOut)),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/community',
        name: 'community',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const CommunityScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation.drive(CurveTween(curve: Curves.easeInOut)),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 2000),
        ),
      ),
      GoRoute(
        path: '/community/qa',
        name: 'communityQA',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const QAScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation.drive(CurveTween(curve: Curves.easeInOut)),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/about',
        name: 'about',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const AboutScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation.drive(CurveTween(curve: Curves.easeInOut)),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/1',
        name: 'chapter1',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Chapter1Screen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation.drive(CurveTween(curve: Curves.easeInOut)),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/2',
        name: 'chapter2',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Chapter2Screen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation.drive(CurveTween(curve: Curves.easeInOut)),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/3',
        name: 'chapter3',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Chapter3Screen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation.drive(CurveTween(curve: Curves.easeInOut)),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/4',
        name: 'chapter4',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Chapter4Screen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation.drive(CurveTween(curve: Curves.easeInOut)),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      // Detail Routes for Chapter 4
      GoRoute(
        path: '/chapter/4/layout-basics',
        name: 'ch4LayoutBasics',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch4LayoutBasicsDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/4/important-widgets',
        name: 'ch4ImportantWidgets',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch4ImportantWidgetsDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/4/spacing-widgets',
        name: 'ch4SpacingWidgets',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch4SpacingWidgetsDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/4/widget-inspection',
        name: 'ch4WidgetInspection',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch4WidgetInspectionDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/4/animations-styling',
        name: 'ch4AnimationsStyling',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch4AnimationsStylingDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/4/figma-to-flutter',
        name: 'ch4FigmaToFlutter',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch4FigmaToFlutterDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/4/layout-importance',
        name: 'ch4LayoutImportance',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch4LayoutImportanceDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/5',
        name: 'chapter5',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Chapter5Screen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation.drive(CurveTween(curve: Curves.easeInOut)),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      // Detail Routes for Chapter 5
      GoRoute(
        path: '/chapter/5/navigation-overview',
        name: 'ch5NavigationOverview',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch5NavigationOverviewDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/5/navigator-basics',
        name: 'ch5NavigatorBasics',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch5NavigatorBasicsDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/5/go-router-basics',
        name: 'ch5GoRouterBasics',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch5GoRouterBasicsDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/5/go-router-advanced',
        name: 'ch5GoRouterAdvanced',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch5GoRouterAdvancedDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/5/passing-data',
        name: 'ch5PassingData',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch5PassingDataDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/5/deep-links',
        name: 'ch5DeepLinks',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch5DeepLinksDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/5/bottom-navigation',
        name: 'ch5BottomNavigation',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch5BottomNavigationDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/5/transition-patterns',
        name: 'ch5TransitionPatterns',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch5TransitionPatternsDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/6',
        name: 'chapter6',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Chapter6Screen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation.drive(CurveTween(curve: Curves.easeInOut)),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      // Detail Routes for Chapter 6
      GoRoute(
        path: '/chapter/6/overview',
        name: 'ch6Overview',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch6OverviewDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/6/setstate',
        name: 'ch6SetState',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch6SetStateDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/6/notifiers',
        name: 'ch6Notifiers',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch6NotifiersDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/6/inherited',
        name: 'ch6Inherited',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch6InheritedDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/6/provider',
        name: 'ch6Provider',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch6ProviderDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/6/riverpod',
        name: 'ch6Riverpod',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch6RiverpodDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/6/bloc',
        name: 'ch6Bloc',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch6BlocDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/6/redux',
        name: 'ch6Redux',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch6ReduxDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/6/getx',
        name: 'ch6GetX',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch6GetXDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/6/mobx',
        name: 'ch6MobX',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch6MobXDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/6/streams',
        name: 'ch6Streams',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch6StreamsDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/6/architecture',
        name: 'ch6Architecture',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch6ArchitectureDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      // Chapter 6 BLoC deep-dives
      GoRoute(
        path: '/chapter/6/bloc/compare',
        name: 'ch6BlocCompare',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch6BlocCompareDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/6/bloc/streams',
        name: 'ch6BlocStreams',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch6BlocStreamsDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/6/bloc/testing',
        name: 'ch6BlocTesting',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch6BlocTestingDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      // Chapter 6 Riverpod deep-dives
      GoRoute(
        path: '/chapter/6/riverpod/providers',
        name: 'ch6RiverpodProviders',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch6RiverpodProvidersDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/6/riverpod/state-notifier',
        name: 'ch6RiverpodStateNotifier',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch6RiverpodStateNotifierDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/6/riverpod/async',
        name: 'ch6RiverpodAsync',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch6RiverpodAsyncDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      // Chapter 6 Provider deep-dives
      GoRoute(
        path: '/chapter/6/provider/types',
        name: 'ch6ProviderTypes',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch6ProviderTypesDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/6/provider/selectors',
        name: 'ch6ProviderSelectors',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch6ProviderSelectorsDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      // Chapter 6 GetX deep-dives
      GoRoute(
        path: '/chapter/6/getx/state',
        name: 'ch6GetXState',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch6GetXStateDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/6/getx/di',
        name: 'ch6GetXDi',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch6GetXDiDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/6/getx/routing',
        name: 'ch6GetXRouting',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch6GetXRoutingDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/7',
        name: 'chapter7',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Chapter7Screen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation.drive(CurveTween(curve: Curves.easeInOut)),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      // Detail Routes for Chapter 7
      GoRoute(
        path: '/chapter/7/overview',
        name: 'ch7Overview',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch7OverviewDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/7/http-basics',
        name: 'ch7HttpBasics',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch7HttpBasicsDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/7/json-parsing',
        name: 'ch7JsonParsing',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch7JsonParsingDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/7/models',
        name: 'ch7Models',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch7ModelsDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/7/repository',
        name: 'ch7Repository',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch7RepositoryDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/7/error-handling',
        name: 'ch7ErrorHandling',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch7ErrorHandlingDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/7/auth',
        name: 'ch7Auth',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch7AuthDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/7/pagination',
        name: 'ch7Pagination',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch7PaginationDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/7/upload-download',
        name: 'ch7UploadDownload',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch7UploadDownloadDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/7/offline-caching',
        name: 'ch7OfflineCaching',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch7OfflineCachingDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/7/reqres',
        name: 'ch7Reqres',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch7ReqresDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/7/postman',
        name: 'ch7Postman',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch7PostmanDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/7/testing',
        name: 'ch7Testing',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch7TestingDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/7/json-serializable',
        name: 'ch7JsonSerializable',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch7JsonSerializableDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/8',
        name: 'chapter8',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Chapter8Screen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation.drive(CurveTween(curve: Curves.easeInOut)),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      // Detail Routes for Chapter 8
      GoRoute(
        path: '/chapter/8/setup',
        name: 'ch8Setup',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch8SetupDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/8/auth',
        name: 'ch8Auth',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch8AuthDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/8/firestore-crud',
        name: 'ch8FirestoreCrud',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch8FirestoreCrudDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/8/queries',
        name: 'ch8Queries',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch8QueriesDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/8/realtime',
        name: 'ch8Realtime',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch8RealtimeDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/8/rules',
        name: 'ch8Rules',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch8RulesDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/8/preferences',
        name: 'ch8Preferences',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch8PreferencesDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/8/architecture',
        name: 'ch8Architecture',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch8ArchitectureDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/8/firestore-vs-rtdb',
        name: 'ch8FirestoreVsRtdb',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch8FirestoreVsRtdbDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/8/storage',
        name: 'ch8Storage',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch8StorageDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/8/workflow',
        name: 'ch8Workflow',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch8WorkflowDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/9',
        name: 'chapter9',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Chapter9Screen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation.drive(CurveTween(curve: Curves.easeInOut)),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      // Detail Routes for Chapter 9
      GoRoute(
        path: '/chapter/9/maps',
        name: 'ch9Maps',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch9MapsDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/9/advanced-routing',
        name: 'ch9AdvancedRouting',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch9AdvancedRoutingDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/9/notifications',
        name: 'ch9Notifications',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch9NotificationsDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/9/github',
        name: 'ch9Github',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch9GithubDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/9/clean-architecture',
        name: 'ch9CleanArchitecture',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch9CleanArchitectureDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/9/animations',
        name: 'ch9Animations',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch9AnimationsDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/9/security',
        name: 'ch9Security',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch9SecurityDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/9/performance',
        name: 'ch9Performance',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch9PerformanceDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/9/platform-integration',
        name: 'ch9PlatformIntegration',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch9PlatformIntegrationDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/9/desktop-web',
        name: 'ch9DesktopWeb',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch9DesktopWebDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/9/cicd',
        name: 'ch9CICD',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch9CICDDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      // Detail Routes for Chapter 1
      GoRoute(
        path: '/chapter/1/what-is-flutter-details',
        name: 'whatIsFlutterDetails',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const WhatIsFlutterDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/1/why-choose-flutter-details',
        name: 'whyChooseFlutterDetails',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const WhyChooseFlutterDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/1/setup-instructions-details',
        name: 'setupInstructionsDetails',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const SetupInstructionsDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/1/project-structure-details',
        name: 'projectStructureDetails',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const ProjectStructureDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/1/hello-flutter-details',
        name: 'helloFlutterDetails',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const HelloFlutterDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/1/hot-reload-details',
        name: 'hotReloadDetails',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const HotReloadDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      // Detail Routes for Chapter 2
      GoRoute(
        path: '/chapter/2/what-is-dart-details',
        name: 'whatIsDartDetails',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const WhatIsDartDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/2/variables-details',
        name: 'variablesDetails',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const VariablesDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/2/functions-details',
        name: 'functionsDetails',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const FunctionsDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/2/oop-details',
        name: 'oopDetails',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const OOPDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/2/null-safety-details',
        name: 'nullSafetyDetails',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const NullSafetyDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/2/dartpad-details',
        name: 'dartpadDetails',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const DartPadDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      // Detail Routes for Chapter 3
      GoRoute(
        path: '/chapter/3/stateless-vs-stateful',
        name: 'ch3StatelessStateful',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch3StatelessStatefulDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/3/widget-tree',
        name: 'ch3WidgetTree',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch3WidgetTreeDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/3/core-widgets',
        name: 'ch3CoreWidgets',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch3CoreWidgetsDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/3/general-widgets',
        name: 'ch3GeneralWidgets',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch3GeneralWidgetsDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/3/scaffold-appbar',
        name: 'ch3ScaffoldAppBar',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch3ScaffoldAppBarDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/3/assets-images',
        name: 'ch3AssetsImages',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch3AssetsImagesDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/3/layouts',
        name: 'ch3Layouts',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch3LayoutsDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/3/materialapp-common',
        name: 'ch3MaterialAppCommon',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch3MaterialAppCommonDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/3/wrapping-widgets',
        name: 'ch3WrappingWidgets',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch3WrappingWidgetsDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/3/container-multichild',
        name: 'ch3ContainerMultiChild',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch3ContainerMultiChildDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
      GoRoute(
        path: '/chapter/3/suffix-icons',
        name: 'ch3SuffixIcons',
        pageBuilder: (context, state) => CustomTransitionPage(
          child: const Ch3SuffixIconsDetailsScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: animation.drive(
                Tween(begin: const Offset(1.0, 0.0), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeInOut)),
              ),
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 300),
        ),
      ),
    ],
    observers: <NavigatorObserver>[
      _AppNavigatorObserver(),
    ],
    debugLogDiagnostics: false,
  );
}

class _AppNavigatorObserver extends NavigatorObserver {
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    print('Navigator: Pushed ${route.settings.name}');
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    print('Navigator: Popped ${route.settings.name}');
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    print('Navigator: Replaced ${oldRoute?.settings.name} with ${newRoute?.settings.name}');
  }
}



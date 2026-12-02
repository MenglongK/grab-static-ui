import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/grab_colors.dart';
import '../widgets/grab_header.dart';
import '../widgets/services_section.dart';
import '../widgets/quick_actions_row.dart';
import '../widgets/request_now_section.dart';
import '../widgets/food_feed_section.dart';
import '../widgets/feed_filter_chips.dart';
import '../widgets/grab_feed_grid.dart';
import '../widgets/floating_cart_button.dart';
import '../widgets/grab_bottom_nav_bar.dart';

class GrabHomeScreen extends StatefulWidget {
  const GrabHomeScreen({super.key});

  @override
  State<GrabHomeScreen> createState() => _GrabHomeScreenState();
}

class _GrabHomeScreenState extends State<GrabHomeScreen> {
  int _selectedNavIndex = 0;
  bool _isTopBarVisible = true;
  bool _isBottomBarVisible = true;
  double _lastScrollOffset = 0.0;

  bool _onScrollNotification(ScrollNotification notification) {
    if (notification is ScrollUpdateNotification) {
      final double currentOffset = notification.metrics.pixels;
      final double delta = currentOffset - _lastScrollOffset;

      if (currentOffset <= 10) {
        // Reached the very top (out of scroll)
        if (!_isTopBarVisible || !_isBottomBarVisible) {
          setState(() {
            _isTopBarVisible = true;
            _isBottomBarVisible = true;
          });
        }
      } else if (delta > 5 && currentOffset > 30) {
        // Scrolling down (finger moves up) -> Hide both top and bottom bars
        if (_isTopBarVisible || _isBottomBarVisible) {
          setState(() {
            _isTopBarVisible = false;
            _isBottomBarVisible = false;
          });
        }
      } else if (delta < -5) {
        // Scrolling up (finger moves down) -> Show bottom bar only; top bar stays hidden
        if (!_isBottomBarVisible) {
          setState(() {
            _isBottomBarVisible = true;
          });
        }
      }

      _lastScrollOffset = currentOffset;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final mediaPadding = MediaQuery.paddingOf(context);
    final statusBarHeight = mediaPadding.top;
    final bottomInset = mediaPadding.bottom;
    final topBarHeight = statusBarHeight + 58.0;
    final scrollBottomPadding = (bottomInset > 0 ? bottomInset : 8.0) + 128.0;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: _isTopBarVisible
          ? const SystemUiOverlayStyle(
              statusBarColor: GrabColors.headerGreen,
              statusBarIconBrightness: Brightness.light,
              statusBarBrightness: Brightness.dark,
            )
          : const SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.dark,
              statusBarBrightness: Brightness.light,
            ),
      child: Scaffold(
        backgroundColor: GrabColors.lightGreyBg,
        body: Stack(
          children: [
            // Scrollable Content
            NotificationListener<ScrollNotification>(
              onNotification: _onScrollNotification,
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                padding: EdgeInsets.only(
                  top: topBarHeight,
                  bottom: scrollBottomPadding,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    // 1. Two-row paginated categories grid with crisp vector icons
                    ServicesSection(),
                    SizedBox(height: 4),

                    // 2. View ABA PAY & Schedule Ride cards
                    QuickActionsRow(),
                    SizedBox(height: 6),

                    // 3. "Request Now" section with GrabFood locker banner
                    RequestNowSection(),
                    SizedBox(height: 12),

                    // 4. Best Seafood & Matcha drink ad cards
                    FoodFeedSection(),
                    SizedBox(height: 14),

                    // 5. Interactive Filter Chips
                    FeedFilterChips(),
                    SizedBox(height: 12),

                    // 6. Section Header: Recommended For You
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'Recommended For You',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1C1C1C),
                          letterSpacing: -0.3,
                        ),
                      ),
                    ),
                    SizedBox(height: 8),

                    // 7. Rich Store & Food Recommendations Feed Grid (12 items + GrabUnlimited)
                    GrabFeedGrid(),
                  ],
                ),
              ),
            ),

            // Top Header Bar (Animated Slide)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: AnimatedSlide(
                offset: Offset(0, _isTopBarVisible ? 0.0 : -1.0),
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeInOutCubic,
                child: Container(
                  color: GrabColors.headerGreen,
                  child: SafeArea(
                    bottom: false,
                    child: const GrabHeader(),
                  ),
                ),
              ),
            ),

            // Bottom Navigation Bar + Floating Shopping Bag Button
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: IgnorePointer(
                ignoring: !_isBottomBarVisible,
                child: AnimatedSlide(
                  offset: Offset(0, _isBottomBarVisible ? 0.0 : 1.0),
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeInOutCubic,
                  child: AnimatedOpacity(
                    opacity: _isBottomBarVisible ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 200),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 16, bottom: 16),
                          child: FloatingCartButton(
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Shopping Bag opened'),
                                  duration: Duration(seconds: 1),
                                ),
                              );
                            },
                          ),
                        ),
                        GrabBottomNavBar(
                          selectedIndex: _selectedNavIndex,
                          onItemSelected: (index) {
                            setState(() {
                              _selectedNavIndex = index;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

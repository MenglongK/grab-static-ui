import 'package:flutter/material.dart';
import '../theme/grab_colors.dart';

class GrabBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemSelected;

  const GrabBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.paddingOf(context).bottom;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Colors.grey.shade200, width: 1.0),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      padding: EdgeInsets.only(
        top: 6,
        bottom: bottomPadding > 0 ? bottomPadding : 8,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // 1. Home
          _buildNavItem(
            index: 0,
            label: 'Home',
            icon: Icons.home_rounded,
            isSelected: selectedIndex == 0,
          ),

          // 2. Moments (with red dot badge)
          _buildNavItem(
            index: 1,
            label: 'Moments',
            icon: Icons.explore_outlined,
            isSelected: selectedIndex == 1,
            hasRedDot: true,
          ),

          // 3. Payment
          _buildNavItem(
            index: 2,
            label: 'Payment',
            icon: Icons.account_balance_wallet_outlined,
            isSelected: selectedIndex == 2,
          ),

          // 4. Activity
          _buildNavItem(
            index: 3,
            label: 'Activity',
            icon: Icons.receipt_long_outlined,
            isSelected: selectedIndex == 3,
          ),

          // 5. Messages (with "2" count badge)
          _buildNavItem(
            index: 4,
            label: 'Messages',
            icon: Icons.chat_bubble_outline_rounded,
            isSelected: selectedIndex == 4,
            badgeCount: 2,
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required String label,
    required IconData icon,
    required bool isSelected,
    bool hasRedDot = false,
    int? badgeCount,
  }) {
    final color = isSelected ? GrabColors.accentGreen : const Color(0xFF6E7375);

    return InkWell(
      onTap: () => onItemSelected(index),
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon with optional badge
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(
                  icon,
                  size: 25,
                  color: color,
                ),

                // Red dot badge (e.g. Moments)
                if (hasRedDot)
                  Positioned(
                    top: -1,
                    right: -2,
                    child: Container(
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: GrabColors.badgeRed,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 1.2),
                      ),
                    ),
                  ),

                // Count badge (e.g. Messages: 2)
                if (badgeCount != null)
                  Positioned(
                    top: -3,
                    right: -6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                      decoration: BoxDecoration(
                        color: GrabColors.badgeRed,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.white, width: 1.2),
                      ),
                      constraints: const BoxConstraints(minWidth: 15, minHeight: 15),
                      child: Center(
                        child: Text(
                          '$badgeCount',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            height: 1.0,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 3),

            // Label
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: color,
                letterSpacing: -0.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

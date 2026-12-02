import 'package:flutter/material.dart';
import '../theme/grab_colors.dart';

/// Crisp, high-resolution vector icons for Grab home menu categories
class GrabServiceIcons {
  GrabServiceIcons._();

  /// 1. Food: Plate with fried rice, garnish and sunny-side-up egg
  static Widget food() {
    return SizedBox(
      width: 48,
      height: 48,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Plate base (porcelain white with subtle shadow)
          Container(
            width: 44,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0xFFF0FDF4),
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFDCFCE7), width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
          ),
          // Food bowl / fried rice bed
          Container(
            width: 34,
            height: 28,
            decoration: const BoxDecoration(
              color: Color(0xFFFBBF24), // Golden yellow rice
              shape: BoxShape.circle,
            ),
          ),
          // Cilantro / green garnish
          Positioned(
            left: 10,
            top: 14,
            child: Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Color(0xFF16A34A),
                shape: BoxShape.circle,
              ),
            ),
          ),
          // Sunny-side egg (white)
          Container(
            width: 20,
            height: 18,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 2,
                ),
              ],
            ),
          ),
          // Sunny egg yolk (orange-yellow)
          Container(
            width: 11,
            height: 11,
            decoration: const BoxDecoration(
              color: Color(0xFFEA580C), // Bright orange yolk
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }

  /// 2. Express: Parcel delivery box with Grab green tape
  static Widget express() {
    return SizedBox(
      width: 48,
      height: 48,
      child: Center(
        child: Container(
          width: 40,
          height: 36,
          decoration: BoxDecoration(
            color: const Color(0xFFE29578), // Cardboard kraft brown
            borderRadius: BorderRadius.circular(6),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Top flap contrast
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: 10,
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFD48B6E),
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                  ),
                ),
              ),
              // Green tape horizontal
              Container(
                width: 40,
                height: 7,
                color: GrabColors.primaryGreen,
              ),
              // Green tape vertical
              Container(
                width: 7,
                height: 36,
                color: GrabColors.primaryGreen,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 3. Mart: Shopping basket with groceries
  static Widget mart() {
    return SizedBox(
      width: 48,
      height: 48,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Pineapple leaves poking out
          Positioned(
            top: 4,
            right: 12,
            child: Icon(Icons.eco_rounded, color: Colors.green.shade700, size: 16),
          ),
          // Pineapple body
          Positioned(
            top: 12,
            right: 14,
            child: Container(
              width: 10,
              height: 12,
              decoration: BoxDecoration(
                color: const Color(0xFFF59E0B),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          // Milk carton / bottle poking out
          Positioned(
            top: 6,
            left: 12,
            child: Container(
              width: 8,
              height: 14,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(2),
                border: Border.all(color: Colors.grey.shade300, width: 0.8),
              ),
            ),
          ),
          // Basket base (Grab Green)
          Positioned(
            bottom: 4,
            child: Container(
              width: 38,
              height: 24,
              decoration: BoxDecoration(
                color: GrabColors.primaryGreen,
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(8),
                  top: Radius.circular(4),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.12),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Icon(
                Icons.grid_view_rounded,
                color: Colors.white70,
                size: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 4. Nham24: Signature teal circular badge with white scooter
  static Widget nham24() {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: const Color(0xFF00BDC7), // Nham24 signature teal
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00BDC7).withValues(alpha: 0.35),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: const Center(
        child: Icon(
          Icons.two_wheeler_rounded,
          color: Colors.white,
          size: 26,
        ),
      ),
    );
  }

  /// 5. Car: Modern green passenger car
  static Widget car() {
    return SizedBox(
      width: 48,
      height: 48,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFFE8F8F0),
              shape: BoxShape.circle,
            ),
          ),
          const Icon(
            Icons.directions_car_filled_rounded,
            color: GrabColors.primaryGreen,
            size: 30,
          ),
        ],
      ),
    );
  }

  /// 6. Bike: Green delivery scooter
  static Widget bike() {
    return SizedBox(
      width: 48,
      height: 48,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: Color(0xFFE8F8F0),
              shape: BoxShape.circle,
            ),
          ),
          const Icon(
            Icons.two_wheeler_rounded,
            color: GrabColors.primaryGreen,
            size: 28,
          ),
        ],
      ),
    );
  }

  /// 7. Transport: Green Car + TukTuk duo
  static Widget transport() {
    return SizedBox(
      width: 48,
      height: 48,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: Color(0xFFE0F2F1),
              shape: BoxShape.circle,
            ),
          ),
          const Positioned(
            left: 5,
            child: Icon(
              Icons.electric_rickshaw_rounded,
              color: GrabColors.primaryGreen,
              size: 22,
            ),
          ),
          const Positioned(
            right: 5,
            child: Icon(
              Icons.directions_car_filled_rounded,
              color: GrabColors.primaryGreen,
              size: 24,
            ),
          ),
        ],
      ),
    );
  }

  /// 8. Mall: Shopping bag with cosmetics and brushes
  static Widget mall() {
    return SizedBox(
      width: 48,
      height: 48,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Makeup brushes & lipstick poking out
          Positioned(
            top: 4,
            left: 14,
            child: Container(
              width: 4,
              height: 14,
              decoration: BoxDecoration(
                color: const Color(0xFFD97706),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          Positioned(
            top: 2,
            right: 14,
            child: Container(
              width: 5,
              height: 16,
              decoration: BoxDecoration(
                color: const Color(0xFFE11D48), // Lipstick red
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          // Shopping bag
          Positioned(
            bottom: 4,
            child: Container(
              width: 36,
              height: 28,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: const Color(0xFFE5E7EB), width: 1.2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 12,
                    height: 6,
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFDB2777), width: 1.2),
                      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(4)),
                    ),
                  ),
                  const SizedBox(height: 2),
                  const Icon(
                    Icons.shopping_bag_outlined,
                    color: Color(0xFFDB2777),
                    size: 14,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 9. GoNow: Green TukTuk with red location pin
  static Widget goNow() {
    return SizedBox(
      width: 48,
      height: 48,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: Color(0xFFE8F8F0),
              shape: BoxShape.circle,
            ),
          ),
          const Icon(
            Icons.electric_rickshaw_rounded,
            color: GrabColors.primaryGreen,
            size: 28,
          ),
          // Red location pin on top
          Positioned(
            top: 2,
            left: 6,
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.location_on_rounded,
                color: Color(0xFFDC2626),
                size: 15,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 10. Ride later: Green car with red calendar
  static Widget rideLater() {
    return SizedBox(
      width: 48,
      height: 48,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: Color(0xFFE8F8F0),
              shape: BoxShape.circle,
            ),
          ),
          const Icon(
            Icons.directions_car_filled_rounded,
            color: GrabColors.primaryGreen,
            size: 28,
          ),
          // Red calendar badge on top
          Positioned(
            top: 2,
            right: 4,
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 2,
                  ),
                ],
              ),
              child: const Icon(
                Icons.calendar_month_rounded,
                color: Color(0xFFDC2626),
                size: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 11. TukTuk: Iconic Southeast Asian 3-wheeler auto rickshaw
  static Widget tukTuk() {
    return SizedBox(
      width: 48,
      height: 48,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: Color(0xFFE8F8F0),
              shape: BoxShape.circle,
            ),
          ),
          const Icon(
            Icons.electric_rickshaw_rounded,
            color: GrabColors.primaryGreen,
            size: 30,
          ),
        ],
      ),
    );
  }

  /// 12. Gifts: Golden gift box with green ribbon
  static Widget gifts() {
    return SizedBox(
      width: 48,
      height: 48,
      child: Center(
        child: Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: const Color(0xFFFEF3C7),
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: const Center(
            child: Icon(
              Icons.card_giftcard_rounded,
              color: Color(0xFFD97706),
              size: 24,
            ),
          ),
        ),
      ),
    );
  }
}

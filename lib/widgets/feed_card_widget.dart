import 'package:flutter/material.dart';
import '../models/feed_item.dart';
import '../theme/grab_colors.dart';

class FeedCardWidget extends StatelessWidget {
  final FeedItem item;

  const FeedCardWidget({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: item.onTap ?? () {},
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE5E7EB), width: 1.0),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Top Image Area (High-Definition with Fallback)
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
              child: SizedBox(
                height: item.isSafetyBanner ? 160 : 135,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Base Image (High-Res Network with Asset Fallback)
                    _buildImage(),

                    // Subtle bottom gradient for image depth
                    if (!item.isSafetyBanner)
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        height: 40,
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.transparent,
                                Colors.black.withValues(alpha: 0.25),
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                          ),
                        ),
                      ),

                    // Top-Left "Ad" Badge (if applicable)
                    if (item.isAd)
                      Positioned(
                        top: 8,
                        left: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.65),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: const Text(
                            'Ad',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 9.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),

                    // Optional Brand Logo Overlay
                    if (item.logoWidget != null)
                      Positioned(
                        top: 8,
                        right: 8,
                        child: item.logoWidget!,
                      ),
                  ],
                ),
              ),
            ),

            // Card Body Content
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Authentic Orange Discount Badge
                  if (item.discountTag != null) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2.5),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF95B12), // Signature Grab Orange
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        item.discountTag!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.2,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                  ],

                  // Title (support Khmer script & English)
                  Text(
                    item.title,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1C1C1C),
                      height: 1.2,
                      letterSpacing: -0.2,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),

                  // Bottom Info Row
                  if (item.isSafetyBanner)
                    Row(
                      children: [
                        Container(
                          width: 16,
                          height: 16,
                          decoration: const BoxDecoration(
                            color: GrabColors.primaryGreen,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            'G',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 9,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Text(
                          'Grab',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF6E7375),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    )
                  else
                    Row(
                      children: [
                        // Rating (if available)
                        if (item.rating != null) ...[
                          const Icon(
                            Icons.star_rounded,
                            color: Color(0xFFF59E0B),
                            size: 16,
                          ),
                          const SizedBox(width: 3),
                          Text(
                            '${item.rating}',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF4B5563),
                            ),
                          ),
                        ],

                        const Spacer(),

                        // Category Distance Icon (fork/knife for food, basket for mart)
                        Icon(
                          item.isGrocery
                              ? Icons.shopping_basket_outlined
                              : Icons.restaurant_rounded,
                          color: const Color(0xFF6E7375),
                          size: 13,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          item.distance,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF6E7375),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImage() {
    if (item.networkImageUrl != null && item.networkImageUrl!.isNotEmpty) {
      return Image.network(
        item.networkImageUrl!,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return _buildAssetFallback();
        },
      );
    }
    return _buildAssetFallback();
  }

  Widget _buildAssetFallback() {
    return Image.asset(
      item.imagePath,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: Colors.grey.shade100,
          child: Center(
            child: Icon(
              item.isGrocery ? Icons.storefront_rounded : Icons.restaurant_rounded,
              color: Colors.grey.shade400,
              size: 36,
            ),
          ),
        );
      },
    );
  }
}

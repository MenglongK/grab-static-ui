import 'package:flutter/material.dart';
import '../models/feed_item.dart';
import 'feed_card_widget.dart';
import 'grab_unlimited_banner.dart';

class GrabFeedGrid extends StatelessWidget {
  const GrabFeedGrid({super.key});

  static const List<FeedItem> _feedItems = [
    // 1. Pizza Hut
    FeedItem(
      title: 'Pizza Hut Kampuchea Krom',
      imagePath: 'assets/images/feed_pizza_hut.png',
      networkImageUrl: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=600&auto=format&fit=crop&q=80',
      discountTag: '15,200៛ off',
      rating: 4.5,
      distance: '0.1km',
      isAd: true,
      isGrocery: false,
    ),
    // 2. 25th Store
    FeedItem(
      title: '25th Store សន្សំម៉ុក',
      imagePath: 'assets/images/feed_25th_store.png',
      networkImageUrl: 'https://images.unsplash.com/photo-1544025162-d76694265947?w=600&auto=format&fit=crop&q=80',
      discountTag: '21% off',
      distance: '0.3km',
      isGrocery: true,
    ),

    // 3. AudioProtect Safety Banner
    FeedItem(
      title: 'Even more protection on rides!',
      imagePath: 'assets/images/feed_audioprotect.png',
      distance: '',
      isSafetyBanner: true,
      subtitle: 'Grab',
    ),
    // 4. DAY ONE - RUPP
    FeedItem(
      title: 'DAY ONE - RUPP',
      imagePath: 'assets/images/feed_day_one.png',
      networkImageUrl: 'https://images.unsplash.com/photo-1541167760496-1628856ab772?w=600&auto=format&fit=crop&q=80',
      discountTag: '30% off',
      rating: 4.6,
      distance: '0.6km',
      isGrocery: false,
    ),

    // 5. Mamalala Malatang
    FeedItem(
      title: 'Mamalala Malatang',
      imagePath: 'assets/images/feed_mamalala.png',
      networkImageUrl: 'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?w=600&auto=format&fit=crop&q=80',
      discountTag: '5% off',
      rating: 4.3,
      distance: '0.3km',
      isAd: true,
      isGrocery: false,
    ),
    // 6. Tulip Shop
    FeedItem(
      title: 'Tulip Shop',
      imagePath: 'assets/images/feed_tulip_shop.png',
      networkImageUrl: 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?w=600&auto=format&fit=crop&q=80',
      discountTag: '20,000៛ off',
      distance: '0.4km',
      isGrocery: true,
    ),

    // 7. Brown Coffee and Bakery
    FeedItem(
      title: 'Brown Coffee - BKK1',
      imagePath: 'assets/images/ad_matcha.png',
      networkImageUrl: 'https://images.unsplash.com/photo-1509042239860-f550ce710b93?w=600&auto=format&fit=crop&q=80',
      discountTag: '15% off',
      rating: 4.9,
      distance: '0.4km',
      isGrocery: false,
    ),
    // 8. KOI Thé
    FeedItem(
      title: 'KOI Thé - BKK1',
      imagePath: 'assets/images/ad_matcha.png',
      networkImageUrl: 'https://images.unsplash.com/photo-1558857563-b37cfb8f5223?w=600&auto=format&fit=crop&q=80',
      discountTag: '20% off',
      rating: 4.8,
      distance: '0.5km',
      isGrocery: false,
    ),

    // 9. Aeon MaxValu Express
    FeedItem(
      title: 'Aeon MaxValu - Toul Kork',
      imagePath: 'assets/images/feed_25th_store.png',
      networkImageUrl: 'https://images.unsplash.com/photo-1579871494447-9811cf80d66c?w=600&auto=format&fit=crop&q=80',
      discountTag: '10,000៛ off',
      rating: 4.7,
      distance: '0.8km',
      isGrocery: true,
    ),
    // 10. Lotteria Cambodia
    FeedItem(
      title: 'Lotteria Monivong',
      imagePath: 'assets/images/feed_pizza_hut.png',
      networkImageUrl: 'https://images.unsplash.com/photo-1626082927389-6cd097cdc6ec?w=600&auto=format&fit=crop&q=80',
      discountTag: '25% off',
      rating: 4.5,
      distance: '0.7km',
      isAd: true,
      isGrocery: false,
    ),

    // 11. Lucky Supermarket
    FeedItem(
      title: 'Lucky Supermarket - Sihanouk',
      imagePath: 'assets/images/feed_tulip_shop.png',
      networkImageUrl: 'https://images.unsplash.com/photo-1542838132-92c53300491e?w=600&auto=format&fit=crop&q=80',
      discountTag: '18,000៛ off',
      distance: '1.2km',
      isGrocery: true,
    ),
    // 12. Tube Coffee
    FeedItem(
      title: 'Tube Coffee - Eden Garden',
      imagePath: 'assets/images/feed_day_one.png',
      networkImageUrl: 'https://images.unsplash.com/photo-1517256064527-09c73fc73e38?w=600&auto=format&fit=crop&q=80',
      discountTag: '30% off',
      rating: 4.7,
      distance: '0.3km',
      isGrocery: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Rows 1-3
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: Column(
            children: [
              _buildRow(_feedItems[0], _feedItems[1]),
              const SizedBox(height: 14),
              _buildRow(_feedItems[2], _feedItems[3]),
              const SizedBox(height: 14),
              _buildRow(_feedItems[4], _feedItems[5]),
            ],
          ),
        ),

        // GrabUnlimited Premium Membership Banner
        const GrabUnlimitedBanner(),

        // Rows 4-6 (More high quality recommendations)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: Column(
            children: [
              _buildRow(_feedItems[6], _feedItems[7]),
              const SizedBox(height: 14),
              _buildRow(_feedItems[8], _feedItems[9]),
              const SizedBox(height: 14),
              _buildRow(_feedItems[10], _feedItems[11]),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRow(FeedItem left, FeedItem right) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: FeedCardWidget(item: left)),
        const SizedBox(width: 12),
        Expanded(child: FeedCardWidget(item: right)),
      ],
    );
  }
}

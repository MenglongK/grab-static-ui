import 'package:flutter/material.dart';
import '../models/service_item.dart';
import 'service_icon_widgets.dart';

class ServicesSection extends StatefulWidget {
  const ServicesSection({super.key});

  @override
  State<ServicesSection> createState() => _ServicesSectionState();
}

class _ServicesSectionState extends State<ServicesSection> {
  final ScrollController _scrollController = ScrollController();
  int _activePage = 0;

  late final List<ServiceItem> _row1Items;
  late final List<ServiceItem> _row2Items;

  @override
  void initState() {
    super.initState();
    _row1Items = [
      ServiceItem(title: 'Food', icon: GrabServiceIcons.food()),
      ServiceItem(title: 'Express', icon: GrabServiceIcons.express()),
      ServiceItem(title: 'Mart', icon: GrabServiceIcons.mart()),
      ServiceItem(title: 'Nham24', icon: GrabServiceIcons.nham24()),
      ServiceItem(title: 'Car', icon: GrabServiceIcons.car()),
      ServiceItem(title: 'Bike', icon: GrabServiceIcons.bike(), isPartial: true),
    ];

    _row2Items = [
      ServiceItem(title: 'Transport', icon: GrabServiceIcons.transport()),
      ServiceItem(title: 'Mall', icon: GrabServiceIcons.mall()),
      ServiceItem(title: 'GoNow', icon: GrabServiceIcons.goNow()),
      ServiceItem(title: 'Ride later', icon: GrabServiceIcons.rideLater()),
      ServiceItem(title: 'TukTuk', icon: GrabServiceIcons.tukTuk()),
      ServiceItem(title: 'Gifts', icon: GrabServiceIcons.gifts(), isPartial: true),
    ];

    _scrollController.addListener(() {
      final offset = _scrollController.offset;
      final newPage = offset > 80 ? 1 : 0;
      if (newPage != _activePage) {
        setState(() {
          _activePage = newPage;
        });
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.only(top: 14, bottom: 10),
      child: Column(
        children: [
          // Horizontally scrollable 2 rows
          SingleChildScrollView(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Row 1
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: _row1Items.map((item) => _buildServiceTile(item)).toList(),
                ),
                const SizedBox(height: 14),
                // Row 2
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: _row2Items.map((item) => _buildServiceTile(item)).toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Pagination Dots indicator
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Active pill
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: _activePage == 0 ? 20 : 5,
                height: 4,
                decoration: BoxDecoration(
                  color: _activePage == 0 ? const Color(0xFF1C1C1C) : const Color(0xFFD1D5DB),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 4),
              // Second dot
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: _activePage == 1 ? 20 : 5,
                height: 4,
                decoration: BoxDecoration(
                  color: _activePage == 1 ? const Color(0xFF1C1C1C) : const Color(0xFFD1D5DB),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildServiceTile(ServiceItem item) {
    return Container(
      width: 76,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      child: InkWell(
        onTap: item.onTap ?? () {},
        borderRadius: BorderRadius.circular(12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Crisp Vector Icon
            SizedBox(
              height: 48,
              width: 50,
              child: Center(child: item.icon),
            ),
            const SizedBox(height: 6),
            // Title
            Text(
              item.title,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
                color: Color(0xFF1C1C1C),
                letterSpacing: -0.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

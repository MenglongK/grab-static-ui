import 'package:flutter/material.dart';

class FeedItem {
  final String title;
  final String imagePath;
  final String? networkImageUrl;
  final String? logoOverlayPath;
  final Widget? logoWidget;
  final String? discountTag;
  final double? rating;
  final String distance;
  final bool isGrocery;
  final bool isAd;
  final bool isSafetyBanner;
  final String? subtitle;
  final VoidCallback? onTap;

  const FeedItem({
    required this.title,
    required this.imagePath,
    this.networkImageUrl,
    this.logoOverlayPath,
    this.logoWidget,
    this.discountTag,
    this.rating,
    required this.distance,
    this.isGrocery = false,
    this.isAd = false,
    this.isSafetyBanner = false,
    this.subtitle,
    this.onTap,
  });
}

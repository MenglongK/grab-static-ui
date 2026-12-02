import 'package:flutter/material.dart';

class ServiceItem {
  final String title;
  final Widget icon;
  final bool isPartial;
  final VoidCallback? onTap;

  const ServiceItem({
    required this.title,
    required this.icon,
    this.isPartial = false,
    this.onTap,
  });
}

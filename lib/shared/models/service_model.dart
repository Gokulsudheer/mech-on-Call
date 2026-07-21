import 'package:flutter/material.dart';

class ServiceModel {
  const ServiceModel({
    required this.title,
    required this.icon,
    required this.subtitle,
    this.color,
  });

  final String title;
  final IconData icon;
  final String subtitle;
  final Color? color;
}

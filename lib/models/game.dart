import 'package:flutter/material.dart';

import '../utils/currency_format.dart';

class TopUpPackage {
  final String label;
  final int price;

  const TopUpPackage(this.label, this.price);

  String get priceLabel => formatRupiah(price);
}

class Game {
  final String id;
  final String name;
  final String category;
  final String publisher;
  final String description;
  final String imagePath;
  final Color color;
  final String initials;
  final List<TopUpPackage> packages;

  const Game({
    required this.id,
    required this.name,
    required this.category,
    required this.publisher,
    required this.description,
    required this.imagePath,
    required this.color,
    required this.initials,
    required this.packages,
  });

  String get startPriceLabel => 'Mulai ${formatRupiah(packages.first.price)}';
}

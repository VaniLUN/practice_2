import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class NewsMainBar extends StatelessWidget {
  const NewsMainBar({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final formatter = DateFormat('EEEE, dd.MM.yyyy', 'ru_RU');
    final formatted = formatter.format(now);
    final capitalized = formatted[0].toUpperCase() + formatted.substring(1);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 50),
      child: Center(
        child: Text(
          capitalized,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
    );
  }
}

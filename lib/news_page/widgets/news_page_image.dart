import 'package:flutter/material.dart';

class NewsPageImage extends StatelessWidget {
  const NewsPageImage({super.key, required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: Image.asset(
          image,
          fit: BoxFit.cover,
          height: MediaQuery.of(context).size.height * 0.35,
        ),
      ),
    );
  }
}

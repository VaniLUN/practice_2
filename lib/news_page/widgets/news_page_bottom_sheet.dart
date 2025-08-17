import 'package:flutter/material.dart';

class NewsPageBottomSheet extends StatelessWidget {
  const NewsPageBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(30, 20, 30, 32),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            iconbuilder('lib/assets/icons/Vector1.png'),
            iconbuilder('lib/assets/icons/Vector2.png'),
            iconbuilder('lib/assets/icons/Vector3.png'),
            iconbuilder('lib/assets/icons/Vector4.png'),
          ],
        ));
  }

  Widget iconbuilder(String icon) {
    return GestureDetector(
      onTap: () {},
      child: Image.asset(
        icon,
        width: 45,
        height: 45,
      ),
    );
  }
}

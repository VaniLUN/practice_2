import 'package:flutter/material.dart';
import 'package:mobile_app2/news_page/widgets/news_page_bottom_sheet.dart';

class NewsPageBar extends StatelessWidget {
  const NewsPageBar({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.fromLTRB(15, 50, 15, 5),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  iconSize: 34,
                  icon: const Icon(
                    Icons.chevron_left,
                    color: Colors.white,
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                IconButton(
                  icon: const Icon(
                    Icons.share,
                    color: Colors.white,
                  ),
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      backgroundColor: Color.fromRGBO(61, 82, 65, 1),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.vertical(top: Radius.circular(15)),
                      ),
                      builder: (context) {
                        return NewsPageBottomSheet();
                      },
                    );
                  },
                ),
              ],
            ),
            Text(title, style: Theme.of(context).textTheme.bodyLarge),
          ],
        ));
  }
}

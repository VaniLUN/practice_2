import 'package:flutter/material.dart';
import 'package:mobile_app2/news_list_page/widgets/news_main_tile.dart';
import 'package:mobile_app2/repositories/models/news_tile_model.dart';

class NewsMainList extends StatelessWidget {
  const NewsMainList({super.key, required this.newsList});
  final List<NewsTileModel> newsList;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Container(
            margin: const EdgeInsets.only(left: 15, top: 0, bottom: 8),
            padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 8),
            decoration: BoxDecoration(
              color: const Color.fromRGBO(24, 40, 2, 1),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: const Color.fromRGBO(0, 0, 0, 0.25),
                  offset: const Offset(0, 4),
                  blurRadius: 4,
                ),
              ],
            ),
            child: Text(
              'Главные события дня',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        ),
        ListView.separated(
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          shrinkWrap: true,
          itemCount: newsList.length,
          physics: NeverScrollableScrollPhysics(),
          separatorBuilder: (context, index) => SizedBox(height: 12),
          itemBuilder: (context, index) {
            return NewsMainTile(
              newsTile: newsList[index],
            );
          },
        ),
      ],
    );
  }
}

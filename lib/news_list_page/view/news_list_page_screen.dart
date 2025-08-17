import 'package:flutter/material.dart';
import 'package:mobile_app2/news_list_page/widgets/news_main_bar.dart';
import 'package:mobile_app2/news_list_page/widgets/news_main_list.dart';
import 'package:mobile_app2/repositories/models/news_tile_model.dart';
import 'package:mobile_app2/repositories/news_main_list_rep.dart';

class NewsListPageScreen extends StatefulWidget {
  const NewsListPageScreen({super.key});

  @override
  State<NewsListPageScreen> createState() => _NewsListPageScreenState();
}

class _NewsListPageScreenState extends State<NewsListPageScreen> {
  late final List<NewsTileModel> newsList;
  @override
  void initState() {
    newsList = NewsMainListRep().getNewsList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color.fromRGBO(61, 82, 65, 1),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              NewsMainBar(),
              NewsMainList(newsList: newsList),
            ],
          ),
        ),
      ),
    );
  }
}

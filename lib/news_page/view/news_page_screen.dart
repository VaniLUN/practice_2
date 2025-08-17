import 'package:flutter/material.dart';
import 'package:mobile_app2/news_page/widgets/news_page_bar.dart';
import 'package:mobile_app2/news_page/widgets/news_page_content.dart';
import 'package:mobile_app2/news_page/widgets/news_page_image.dart';
import 'package:mobile_app2/repositories/models/news_page_model.dart';
import 'package:mobile_app2/repositories/news_page_rep.dart';

class NewsPageScreen extends StatefulWidget {
  const NewsPageScreen({super.key, required this.id});

  final String id;

  @override
  State<NewsPageScreen> createState() => _NewsPageScreenState();
}

class _NewsPageScreenState extends State<NewsPageScreen> {
  late final NewsPageModel newsPage;
  @override
  void initState() {
    newsPage = NewsPageRep().getNewsPage(widget.id);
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
              NewsPageBar(title: newsPage.title),
              NewsPageImage(image: newsPage.image),
              NewsPageContent(content: newsPage.content),
            ],
          ),
        ),
      ),
    );
  }
}

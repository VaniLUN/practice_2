import 'package:mobile_app2/repositories/data/news_page_data.dart';
import 'package:mobile_app2/repositories/models/news_page_model.dart';

class NewsPageRep {
  NewsPageModel getNewsPage(String id) {
    final data = newsPage;
    final dataItem = data.firstWhere(
      (item) => item['id'] == id,
    );
    return NewsPageModel(
      id: dataItem['id'] as String,
      title: dataItem['title'] as String,
      content: dataItem['content'] as String,
      image: dataItem['image'] as String,
    );
  }
}

import 'package:mobile_app2/repositories/data/news.dart';
import 'package:mobile_app2/repositories/models/news_tile_model.dart';

class NewsMainListRep {
  List<NewsTileModel> getNewsList() {
    final data = newsTiles;
    return data.map((item) {
      return NewsTileModel(
        id: item['id'] as String,
        title: item['title'] as String,
        content: item['content'] as String,
        image: item['image'] as String,
      );
    }).toList();
  }
}

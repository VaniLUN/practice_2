import 'package:flutter/material.dart';
import 'package:mobile_app2/news_list_page/news_list_page.dart';
import 'package:mobile_app2/news_page/news_page.dart';

class MyRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(
          builder: (context) => NewsListPageScreen(),
        );
      case '/newspage':
        return MaterialPageRoute(
          builder: (context) => NewsPageScreen(
            id: (settings.arguments as Map<String, dynamic>)['id'],
          ),
        );
      default:
    }
    return MaterialPageRoute(
        builder: (context) => Scaffold(
              body: Text('no route defined'),
            ));
  }
}

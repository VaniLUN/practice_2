import 'package:flutter/material.dart';
import 'package:mobile_app2/routes/router.dart';
import 'package:mobile_app2/themes/theme.dart';

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: theme,
      onGenerateRoute: MyRouter.generateRoute,
      initialRoute: '/',
    );
  }
}

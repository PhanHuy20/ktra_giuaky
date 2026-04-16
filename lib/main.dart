import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'providers/news_provider.dart';
import 'services/news_service.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => NewsProvider(NewsService()),
        ),
      ],
      child: const MyApp(),
    ),
  );
}
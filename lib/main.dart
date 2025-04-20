import 'package:flutter/material.dart';
import 'package:music/models/playlist_provider.dart';
import 'package:music/theme/theme_provider.dart';
import 'package:provider/provider.dart';

import 'home/HomePage.dart';

void main() {
  runApp
    (
    MultiProvider(providers: [
        ChangeNotifierProvider(create: (context)=> ThemeProvider()),
        ChangeNotifierProvider(create: (context)=> PlaylistProvider())
    ],
        child: MyApp(),
  )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: Provider.of<ThemeProvider>(context).themeData,
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

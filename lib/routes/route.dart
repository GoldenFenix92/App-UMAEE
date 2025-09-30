import 'package:flutter/material.dart';

import 'package:app_umaee/screens/login.dart';
import 'package:app_umaee/layout/layout.dart';
import 'package:app_umaee/screens/class_page.dart';
import 'package:app_umaee/screens/news.dart';

Map<String, WidgetBuilder> getApplicationRoutes() {
  return <String, WidgetBuilder>{
    'login': (_) => const LoginPage(),
    'home': (_) => const LayoutHome(),
    'vista_1': (_) => const ClassPage(),
    'vista_2': (_) => const NewsPage(),
  };
}

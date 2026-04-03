import 'package:flutter/material.dart';
import '../pages/cart_page.dart';
import '../pages/categories_page.dart';
import '../pages/create_post_page.dart';
import '../pages/manager_dashboard.dart';
import '../pages/nations_page.dart';
import '../pages/feed_page.dart';
import '../pages/post_detail_page.dart';
import '../pages/WelcomePage .dart';
import '../pages/saved_post_page.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    '/': (context) => const CartPage(),
    '/nations': (context) => const NationsPage(),
    '/welcome': (context) => const WelcomePage(),
    '/feed': (context) => const FeedPage(),
    '/detail': (context) => const PostDetailPage(),
  };
}

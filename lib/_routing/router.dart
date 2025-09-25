import 'package:flutter/material.dart';
import 'package:bingung/_routing/routes.dart';
import 'package:bingung/views/cart.dart';
import 'package:bingung/views/details.dart';
import 'package:bingung/views/home.dart';
import 'package:bingung/views/login.dart';
import 'package:bingung/map.dart';
import 'package:bingung/views/tjongafie.dart';
import 'package:bingung/models/fruit.dart'; // penting! buat casting

Route<dynamic> generateRoute(RouteSettings settings) {
  switch (settings.name) {
    case loginRoute:
      return MaterialPageRoute(builder: (context) => Home());

    case homeViewRoute:
      return MaterialPageRoute(builder: (context) => FruitAppHomePage());

    case detailsViewRoute:
      final fruit = settings.arguments as Fruit;
      return MaterialPageRoute(
        builder: (context) => FruitAppFruitDetails(fruit: fruit),
      );

    case cartViewRoute:
      return MaterialPageRoute(builder: (context) => FruitAppCartView());

    case maps:
      return MaterialPageRoute(builder: (context) => MapsSample());

    case tjongafie:
      return MaterialPageRoute(builder: (context) => Tjongafie());

    default:
      return MaterialPageRoute(builder: (context) => MapsSample());
  }
}

import 'package:flex_sense/presentation/navigation/observer/navigation_app_observer.dart';
import 'package:flutter/material.dart';

class RouteObserverManager {
  static List<NavigatorObserver> listRouteObserver = [
    AppNavObserver(),
  ];
}

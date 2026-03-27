import 'package:flutter/material.dart';

class RouteHistoryObserver extends RouteObserver<PageRoute<dynamic>> {
  static final List<Route<dynamic>> _history = [];

  List<Route<dynamic>> get history => List.unmodifiable(_history);

  @override
  void didPush(Route route, Route? previousRoute) {
    _history.add(route);
    super.didPush(route, previousRoute);
  }

  @override
  void didPop(Route route, Route? previousRoute) {
    _history.remove(route);
    super.didPop(route, previousRoute);
  }

  bool hasRoute(String name) {
    return _history.any((r) => r.settings.name == name);
  }
}

final routeObserver = RouteHistoryObserver();

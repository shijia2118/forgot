enum BaseRoute { home, profile }

extension BaseRouteExtension on BaseRoute {
  bool get isVisible {
    return true;
  }

  static List<BaseRoute> get allVisibleRoutes {
    return BaseRoute.values.where((r) => r.isVisible).toList();
  }

  int get visibleIndex {
    final index = allVisibleRoutes.indexOf(this);
    if (index == -1) {
      throw Exception('BaseRoute.$name is not visible in this environment.');
    }
    return index;
  }

  static BaseRoute fromVisibleIndex(int index) {
    return allVisibleRoutes[index];
  }
}

import 'package:check_off/constants/app_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InfiniteList extends StatelessWidget {
  final Widget child;
  final VoidCallback onNextLoad;
  final void Function(bool)? onScrollBackToTop;
  final bool noBubbleUp;

  const InfiniteList({
    super.key,
    required this.child,
    required this.onNextLoad,
    this.onScrollBackToTop,
    this.noBubbleUp = true,
  });

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: (n) {
        final metrics = n.metrics;
        final isTopEdge = metrics.pixels <= 0;
        final scrollTopVisible =
            metrics.pixels > AppConfig.showScrollToTopThreshold.h;

        final scrollBackToTopCallback = onScrollBackToTop;
        if (scrollBackToTopCallback != null) {
          scrollBackToTopCallback(scrollTopVisible);
        }

        if (metrics.extentAfter == 0 && !isTopEdge) {
          onNextLoad();
        }

        return noBubbleUp;
      },
      child: child,
    );
  }
}

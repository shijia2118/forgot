import 'package:check_off/layouts/navigator_layout.dart';
import 'package:check_off/widgets/common/app_bar_title.dart';
import 'package:check_off/widgets/common/base_text.dart';
import 'package:check_off/widgets/common/spacing.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

class Webview extends StatefulWidget {
  const Webview({
    super.key,
    required this.url,
    this.showLoading = true,
    this.title,
  });

  final String url;
  final bool showLoading;
  final String? title;

  @override
  State<Webview> createState() => _WebviewState();
}

class _WebviewState extends State<Webview> {
  late final WebViewController _controller;
  var loadingPercentage = 0;
  var isLoading = true;

  @override
  void initState() {
    super.initState();
    _initWebViewController();
  }

  void _initWebViewController() {
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.white)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            if (widget.showLoading) {
              setState(() => loadingPercentage = progress);
            }
          },
          onPageStarted: (String url) {
            if (widget.showLoading) {
              setState(() {
                isLoading = true;
              });
            }
          },
          onPageFinished: (String url) {
            if (widget.showLoading) {
              setState(() {
                isLoading = false;
              });
            }
          },
          onWebResourceError: (WebResourceError error) {
            if (widget.showLoading) {
              setState(() {
                isLoading = false;
              });
            }
          },
        ),
      )
      ..addJavaScriptChannel(
        'takeScreenshotHandler',
        onMessageReceived: (JavaScriptMessage message) {
          debugPrint('Received message: ${message.message}');
        },
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    return NavigatorLayout(
      showAppBar: true,
      showLeading: true,
      showNavBar: false,
      appBar: AppBarTitle(title: widget.title ?? ''),
      child: Stack(
        children: [
          WebViewWidget(controller: _controller),

          if (widget.showLoading && isLoading)
            Container(
              color: Colors.white,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(
                      value: loadingPercentage / 100,
                      strokeWidth: 4,
                      backgroundColor: Colors.grey[200],
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Theme.of(context).primaryColor,
                      ),
                    ),

                    const Spacing.vertical(spacing: 16),

                    BaseText(
                      '${'loading.loading'.tr}$loadingPercentage%',
                      level: 4,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

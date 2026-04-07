library;

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:get/get.dart';

class WebviewPage extends StatefulWidget {
  final String url;
  final String? title;
  final bool showAppBar;
  
  const WebviewPage({
    super.key,
    required this.url,
    this.title,
    this.showAppBar = true,
  });
  
  @override
  State<WebviewPage> createState() => _WebviewPageState();
}

class _WebviewPageState extends State<WebviewPage> {
  late final WebViewController _controller;
  final RxBool isLoading = true.obs;
  final RxString pageTitle = ''.obs;
  final RxDouble loadingProgress = 0.0.obs;
  
  @override
  void initState() {
    super.initState();
    _initController();
    _loadUrl();
  }
  
  void _initController() {
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            loadingProgress.value = progress / 100;
          },
          onPageStarted: (String url) {
            isLoading.value = true;
          },
          onPageFinished: (String url) async {
            isLoading.value = false;
            final title = await _controller.getTitle();
            if (title != null && title.isNotEmpty) {
              pageTitle.value = title;
            }
          },
          onWebResourceError: (WebResourceError error) {
            Get.snackbar(
              '错误',
              '加载失败: ${error.description}',
              snackPosition: SnackPosition.BOTTOM,
            );
          },
        ),
      )
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            loadingProgress.value = progress / 100;
          },
          onPageStarted: (String url) {
            isLoading.value = true;
          },
          onPageFinished: (String url) async {
            isLoading.value = false;
            final title = await _controller.getTitle();
            if (title != null && title.isNotEmpty) {
              pageTitle.value = title;
            }
          },
          onWebResourceError: (WebResourceError error) {
            Get.snackbar(
              '错误',
              '加载失败: ${error.description}',
              snackPosition: SnackPosition.BOTTOM,
            );
          },
        ),
      );
  }
  
  void _loadUrl() {
    _controller.loadRequest(Uri.parse(widget.url));
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: widget.showAppBar
          ? AppBar(
              title: Obx(() => Text(
                    pageTitle.value.isNotEmpty
                        ? pageTitle.value
                        : widget.title ?? '加载中...',
                  )),
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF1F2937),
              elevation: 0,
              actions: [
                PopupMenuButton<String>(
                  onSelected: (value) async {
                    switch (value) {
                      case 'refresh':
                        _controller.reload();
                        break;
                      case 'share':
                        break;
                      case 'browser':
                        break;
                    }
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'refresh',
                      child: Text('刷新'),
                    ),
                    const PopupMenuItem(
                      value: 'share',
                      child: Text('分享'),
                    ),
                    const PopupMenuItem(
                      value: 'browser',
                      child: Text('在浏览器中打开'),
                    ),
                  ],
                ),
              ],
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(2),
                child: Obx(() => LinearProgressIndicator(
                      value: loadingProgress.value,
                      backgroundColor: Colors.transparent,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Color(0xFF6366F1),
                      ),
                    )),
              ),
            )
          : null,
      body: WebViewWidget(controller: _controller),
    );
  }
}

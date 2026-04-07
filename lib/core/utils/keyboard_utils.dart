library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class KeyboardUtils {
  KeyboardUtils._();
  
  static void hideKeyboard(BuildContext context) {
    FocusScope.of(context).unfocus();
    FocusManager.instance.primaryFocus?.unfocus();
  }
  
  static void showKeyboard(FocusNode focusNode) {
    focusNode.requestFocus();
  }
  
  static void toggleKeyboard(FocusNode focusNode) {
    if (focusNode.hasFocus) {
      hideKeyboard(Get.context!);
    } else {
      showKeyboard(focusNode);
    }
  }
  
  static bool get isKeyboardVisible {
    final viewInsets = MediaQuery.of(Get.context!).viewInsets;
    return viewInsets.bottom > 0;
  }
  
  static double get keyboardHeight {
    return MediaQuery.of(Get.context!).viewInsets.bottom;
  }
  
  static Widget keyboardDismissWrapper({required Widget child}) {
    return GestureDetector(
      onTap: () => hideKeyboard(Get.context!),
      behavior: HitTestBehavior.translucent,
      child: child,
    );
  }
  
  static Widget autoResizeScrollView({
    required Widget child,
    EdgeInsetsGeometry? padding,
  }) {
    return SingleChildScrollView(
      padding: padding,
      physics: const ClampingScrollPhysics(),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: Get.height - keyboardHeight - 100,
        ),
        child: child,
      ),
    );
  }
}

class KeyboardVisibilityBuilder extends StatefulWidget {
  final Widget Function(BuildContext context, bool isVisible, double height) builder;
  const KeyboardVisibilityBuilder({super.key, required this.builder});
  
  @override
  State<KeyboardVisibilityBuilder> createState() => _KeyboardVisibilityBuilderState();
}

class _KeyboardVisibilityBuilderState extends State<KeyboardVisibilityBuilder>
    with WidgetsBindingObserver {
  bool _isVisible = false;
  double _height = 0;
  
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }
  
  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
  
  @override
  void didChangeMetrics() {
    super.didChangeMetrics();
    final viewInsets = MediaQuery.of(context).viewInsets;
    setState(() {
      _isVisible = viewInsets.bottom > 0;
      _height = viewInsets.bottom;
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return widget.builder(context, _isVisible, _height);
  }
}

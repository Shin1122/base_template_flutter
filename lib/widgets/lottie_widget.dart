library;

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LottieAnimationWidget extends StatelessWidget {
  final String assetName;
  final double? width;
  final double? height;
  final bool repeat;
  final bool reverse;
  final VoidCallback? onComplete;
  final Animation<double>? customAnimation;
  
  const LottieAnimationWidget({
    super.key,
    required this.assetName,
    this.width,
    this.height,
    this.repeat = true,
    this.reverse = false,
    this.onComplete,
    this.customAnimation,
  });
  
  @override
  Widget build(BuildContext context) {
    if (customAnimation != null) {
      return Lottie.asset(
        assetName,
        width: width,
        height: height,
        animate: customAnimation != null,
        onLoaded: (composition) {},
      );
    }
    
    return Lottie.asset(
      assetName,
      width: width,
      height: height,
      repeat: repeat,
      reverse: reverse,
    );
  }
}

class LottieLoadingWidget extends StatelessWidget {
  final String animationAsset;
  final double size;
  final String? text;
  
  const LottieLoadingWidget({
    super.key,
    this.animationAsset = 'assets/animations/loading.json',
    this.size = 100,
    this.text,
  });
  
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        LottieAnimationWidget(
          assetName: animationAsset,
          width: size,
          height: size,
          repeat: true,
        ),
        if (text != null) ...[
          const SizedBox(height: 16),
          Text(
            text!,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF6B7280),
            ),
          ),
        ],
      ],
    );
  }
}

class LottieEmptyState extends StatelessWidget {
  final String animationAsset;
  final String? title;
  final String? message;
  final String? actionText;
  final VoidCallback? onAction;
  
  const LottieEmptyState({
    super.key,
    this.animationAsset = 'assets/animations/empty.json',
    this.title,
    this.message,
    this.actionText,
    this.onAction,
  });
  
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            LottieAnimationWidget(
              assetName: animationAsset,
              width: 200,
              height: 200,
              repeat: true,
            ),
            if (title != null) ...[
              const SizedBox(height: 24),
              Text(
                title!,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1F2937),
                ),
              ),
            ],
            if (message != null) ...[
              const SizedBox(height: 8),
              Text(
                message!,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF9CA3AF),
                ),
                textAlign: TextAlign.center,
              ),
            ],
            if (actionText != null && onAction != null) ...[
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: onAction,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6366F1),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: Text(actionText!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class LottieSuccessState extends StatelessWidget {
  final String animationAsset;
  final String? title;
  final String? message;
  final String? actionText;
  final VoidCallback? onAction;
  
  const LottieSuccessState({
    super.key,
    this.animationAsset = 'assets/animations/success.json',
    this.title = '操作成功',
    this.message,
    this.actionText,
    this.onAction,
  });
  
  @override
  Widget build(BuildContext context) {
    return LottieEmptyState(
      animationAsset: animationAsset,
      title: title,
      message: message,
      actionText: actionText,
      onAction: onAction,
    );
  }
}

class LottieErrorState extends StatelessWidget {
  final String animationAsset;
  final String? title;
  final String? message;
  final String? actionText;
  final VoidCallback? onAction;
  
  const LottieErrorState({
    super.key,
    this.animationAsset = 'assets/animations/error.json',
    this.title = '出错了',
    this.message,
    this.actionText,
    this.onAction,
  });
  
  @override
  Widget build(BuildContext context) {
    return LottieEmptyState(
      animationAsset: animationAsset,
      title: title,
      message: message,
      actionText: actionText,
      onAction: onAction,
    );
  }
}

class LottieNetworkErrorState extends StatelessWidget {
  final String? actionText;
  final VoidCallback? onRetry;
  
  const LottieNetworkErrorState({
    super.key,
    this.actionText,
    this.onRetry,
  });
  
  @override
  Widget build(BuildContext context) {
    return LottieEmptyState(
      animationAsset: 'assets/animations/network_error.json',
      title: '网络连接失败',
      message: '请检查网络设置后重试',
      actionText: actionText ?? '重试',
      onAction: onRetry,
    );
  }
}

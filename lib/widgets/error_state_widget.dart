library;

import 'package:flutter/material.dart';

class ErrorState extends StatelessWidget {
  final String? title;
  final String? message;
  final IconData? icon;
  final String? actionText;
  final VoidCallback? onAction;
  
  const ErrorState({
    super.key,
    this.title,
    this.message,
    this.icon,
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
            if (icon != null) ...[
              Icon(
                icon,
                size: 80,
                color: Colors.red[300],
              ),
              const SizedBox(height: 24),
            ],
            if (title != null) ...[
              Text(
                title!,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1F2937),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
            ],
            if (message != null) ...[
              Text(
                message!,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
            ],
            if (actionText != null && onAction != null) ...[
              ElevatedButton(
                onPressed: onAction,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6366F1),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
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

class NetworkErrorState extends StatelessWidget {
  final VoidCallback? onRetry;
  
  const NetworkErrorState({
    super.key,
    this.onRetry,
  });
  
  @override
  Widget build(BuildContext context) {
    return ErrorState(
      icon: Icons.wifi_off,
      title: '网络错误',
      message: '网络连接失败，请检查网络设置',
      actionText: onRetry != null ? '重试' : null,
      onAction: onRetry,
    );
  }
}

class ServerErrorState extends StatelessWidget {
  final VoidCallback? onRetry;
  
  const ServerErrorState({
    super.key,
    this.onRetry,
  });
  
  @override
  Widget build(BuildContext context) {
    return ErrorState(
      icon: Icons.error_outline,
      title: '服务器错误',
      message: '服务器暂时无法响应，请稍后重试',
      actionText: onRetry != null ? '重试' : null,
      onAction: onRetry,
    );
  }
}

class UnknownErrorState extends StatelessWidget {
  final String? message;
  final VoidCallback? onRetry;
  
  const UnknownErrorState({
    super.key,
    this.message,
    this.onRetry,
  });
  
  @override
  Widget build(BuildContext context) {
    return ErrorState(
      icon: Icons.error_outline,
      title: '出错了',
      message: message ?? '发生了未知错误，请稍后重试',
      actionText: onRetry != null ? '重试' : null,
      onAction: onRetry,
    );
  }
}

library;

import 'package:flutter/material.dart';

class EmptyState extends StatelessWidget {
  final String? title;
  final String? message;
  final IconData? icon;
  final Widget? image;
  final String? actionText;
  final VoidCallback? onAction;
  
  const EmptyState({
    super.key,
    this.title,
    this.message,
    this.icon,
    this.image,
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
            if (image != null) image!,
            if (icon != null) ...[
              Icon(
                icon,
                size: 80,
                color: Colors.grey[300],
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

class NoDataState extends StatelessWidget {
  final String? message;
  final VoidCallback? onRetry;
  
  const NoDataState({
    super.key,
    this.message,
    this.onRetry,
  });
  
  @override
  Widget build(BuildContext context) {
    return EmptyState(
      icon: Icons.inbox_outlined,
      title: '暂无数据',
      message: message ?? '这里空空如也',
      actionText: onRetry != null ? '刷新' : null,
      onAction: onRetry,
    );
  }
}

class NoSearchResultState extends StatelessWidget {
  final String? keyword;
  final VoidCallback? onRetry;
  
  const NoSearchResultState({
    super.key,
    this.keyword,
    this.onRetry,
  });
  
  @override
  Widget build(BuildContext context) {
    return EmptyState(
      icon: Icons.search_off,
      title: '未找到结果',
      message: keyword != null 
          ? '未找到与"$keyword"相关的内容'
          : '未找到相关内容',
      actionText: onRetry != null ? '重新搜索' : null,
      onAction: onRetry,
    );
  }
}

class NoNetworkState extends StatelessWidget {
  final VoidCallback? onRetry;
  
  const NoNetworkState({
    super.key,
    this.onRetry,
  });
  
  @override
  Widget build(BuildContext context) {
    return EmptyState(
      icon: Icons.wifi_off,
      title: '网络连接失败',
      message: '请检查网络设置后重试',
      actionText: onRetry != null ? '重试' : null,
      onAction: onRetry,
    );
  }
}

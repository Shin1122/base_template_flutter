import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class FeedbackPage extends StatelessWidget {
  const FeedbackPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('意见反馈')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(CupertinoIcons.chat_bubble, size: 48, color: Theme.of(context).disabledColor),
            const SizedBox(height: 16),
            Text('暂无内容', style: Theme.of(context).textTheme.bodyLarge),
          ],
        ),
      ),
    );
  }
}

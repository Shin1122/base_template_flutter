import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MessagePage extends StatelessWidget {
  const MessagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('消息')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(CupertinoIcons.mail, size: 48, color: Theme.of(context).disabledColor),
            const SizedBox(height: 16),
            Text('暂无内容', style: Theme.of(context).textTheme.bodyLarge),
          ],
        ),
      ),
    );
  }
}

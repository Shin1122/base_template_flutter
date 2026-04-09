import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class EngineeringDemoPage extends StatelessWidget {
  const EngineeringDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('工程化功能')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(CupertinoIcons.wrench, size: 48, color: Theme.of(context).disabledColor),
            const SizedBox(height: 16),
            Text('请使用首页的 Demo 列表', style: Theme.of(context).textTheme.bodyLarge),
          ],
        ),
      ),
    );
  }
}

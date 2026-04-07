library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class BaseListController<T> extends GetxController {
  final RxList<T> items = <T>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool hasMore = true.obs;
  final RxInt currentPage = 1.obs;
  final int pageSize;
  
  BaseListController({this.pageSize = 20});
  
  Future<List<T>> fetchData(int page, int size);
  
  Future<void> loadData({bool refresh = false}) async {
    if (refresh) {
      currentPage.value = 1;
      hasMore.value = true;
    }
    
    if (!hasMore.value || isLoading.value) return;
    
    isLoading.value = true;
    
    try {
      final newItems = await fetchData(currentPage.value, pageSize);
      
      if (refresh) {
        items.value = newItems;
      } else {
        items.addAll(newItems);
      }
      
      hasMore.value = newItems.length >= pageSize;
      currentPage.value++;
    } catch (e) {
      Get.snackbar('错误', '加载失败: $e');
    } finally {
      isLoading.value = false;
    }
  }
  
  @override
  Future<void> refresh() async {
    await loadData(refresh: true);
  }
  
  Future<void> loadMore() async {
    await loadData();
  }
}

class BaseListPage<T> extends StatelessWidget {
  final BaseListController<T> controller;
  final Widget Function(T item, int index) itemBuilder;
  final Widget? emptyWidget;
  final Widget? loadingWidget;
  final Widget? errorWidget;
  final ScrollController? scrollController;
  final EdgeInsetsGeometry? padding;
  final double? itemExtent;
  
  const BaseListPage({
    super.key,
    required this.controller,
    required this.itemBuilder,
    this.emptyWidget,
    this.loadingWidget,
    this.errorWidget,
    this.scrollController,
    this.padding,
    this.itemExtent,
  });
  
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value && controller.items.isEmpty) {
        return loadingWidget ?? const Center(child: CircularProgressIndicator());
      }
      
      if (controller.items.isEmpty) {
        return emptyWidget ??
            const Center(
              child: Text(
                '暂无数据',
                style: TextStyle(color: Color(0xFF9CA3AF)),
              ),
            );
      }
      
      return ListView.builder(
        controller: scrollController,
        padding: padding,
        itemExtent: itemExtent,
        itemCount: controller.items.length + (controller.hasMore.value ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == controller.items.length) {
            if (controller.isLoading.value) {
              return const Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: CircularProgressIndicator()),
              );
            } else {
              return const Padding(
                padding: EdgeInsets.all(16),
                child: Center(
                  child: Text(
                    '没有更多数据了',
                    style: TextStyle(color: Color(0xFF9CA3AF)),
                  ),
                ),
              );
            }
          }
          
          return itemBuilder(controller.items[index], index);
        },
      );
    });
  }
}

library;

import 'package:flutter/material.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';

class RefreshListController<T> extends GetxController {
  final List<T> _items = [];
  int _page = 1;
  final int _pageSize = 20;
  bool _hasMore = true;
  bool _isLoading = false;
  
  List<T> get items => List.unmodifiable(_items);
  int get page => _page;
  int get pageSize => _pageSize;
  bool get hasMore => _hasMore;
  bool get isLoading => _isLoading;
  
  final Future<List<T>> Function(int page, int pageSize) fetchData;
  final void Function(String error)? onError;
  
  RefreshListController({
    required this.fetchData,
    this.onError,
  });
  
  Future<void> refresh() async {
    _page = 1;
    _hasMore = true;
    await _loadData();
  }
  
  Future<void> loadMore() async {
    if (!_hasMore || _isLoading) return;
    await _loadData();
  }
  
  Future<void> _loadData() async {
    if (_isLoading) return;
    _isLoading = true;
    
    try {
      final newItems = await fetchData(_page, _pageSize);
      
      if (_page == 1) {
        _items.clear();
      }
      
      _items.addAll(newItems);
      _hasMore = newItems.length >= _pageSize;
      
      if (_hasMore) {
        _page++;
      }
      
      update();
    } catch (e) {
      onError?.call(e.toString());
    } finally {
      _isLoading = false;
    }
  }
  
  void addItem(T item) {
    _items.insert(0, item);
    update();
  }
  
  void addItems(List<T> items) {
    _items.addAll(items);
    update();
  }
  
  void removeItem(int index) {
    if (index >= 0 && index < _items.length) {
      _items.removeAt(index);
      update();
    }
  }
  
  void updateItem(int index, T item) {
    if (index >= 0 && index < _items.length) {
      _items[index] = item;
      update();
    }
  }
  
  void clear() {
    _items.clear();
    _page = 1;
    _hasMore = true;
    update();
  }
}

class RefreshListWidget<T> extends StatelessWidget {
  final RefreshListController<T> controller;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;
  final Widget? emptyWidget;
  final Widget? loadingWidget;
  final Widget? errorWidget;
  final EdgeInsetsGeometry? padding;
  final ScrollPhysics? physics;
  final bool shrinkWrap;
  
  const RefreshListWidget({
    super.key,
    required this.controller,
    required this.itemBuilder,
    this.emptyWidget,
    this.loadingWidget,
    this.errorWidget,
    this.padding,
    this.physics,
    this.shrinkWrap = false,
  });
  
  @override
  Widget build(BuildContext context) {
    return GetBuilder<RefreshListController<T>>(
      init: controller,
      builder: (ctrl) {
        return EasyRefresh(
          onRefresh: ctrl.refresh,
          onLoad: ctrl.hasMore ? ctrl.loadMore : null,
          child: ctrl.items.isEmpty
              ? emptyWidget ?? const Center(child: Text('暂无数据'))
              : ListView.builder(
                  padding: padding,
                  physics: physics,
                  shrinkWrap: shrinkWrap,
                  itemCount: ctrl.items.length,
                  itemBuilder: (context, index) {
                    return itemBuilder(context, ctrl.items[index], index);
                  },
                ),
        );
      },
    );
  }
}

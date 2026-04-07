library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchPage extends StatefulWidget {
  final String? hintText;
  final Future<List<dynamic>> Function(String keyword)? onSearch;
  final Widget Function(dynamic item)? itemBuilder;
  final String? emptyText;
  
  const SearchPage({
    super.key,
    this.hintText,
    this.onSearch,
    this.itemBuilder,
    this.emptyText,
  });
  
  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _controller = TextEditingController();
  final RxList<dynamic> results = <dynamic>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool hasSearched = false.obs;
  
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  
  Future<void> _search() async {
    final keyword = _controller.text.trim();
    if (keyword.isEmpty) return;
    
    if (widget.onSearch == null) return;
    
    isLoading.value = true;
    hasSearched.value = true;
    
    try {
      final items = await widget.onSearch!(keyword);
      results.value = items;
    } catch (e) {
      Get.snackbar('错误', '搜索失败: $e');
    } finally {
      isLoading.value = false;
    }
  }
  
  void _clear() {
    _controller.clear();
    results.clear();
    hasSearched.value = false;
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1F2937),
        elevation: 0,
        title: TextField(
          controller: _controller,
          autofocus: true,
          decoration: InputDecoration(
            hintText: widget.hintText ?? '搜索',
            hintStyle: const TextStyle(color: Color(0xFF9CA3AF)),
            border: InputBorder.none,
          ),
          onSubmitted: (_) => _search(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.clear),
            onPressed: _clear,
          ),
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: _search,
          ),
        ],
      ),
      body: Obx(() {
        if (!hasSearched.value) {
          return const Center(
            child: Text(
              '输入关键词进行搜索',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF9CA3AF),
              ),
            ),
          );
        }
        
        if (isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        
        if (results.isEmpty) {
          return Center(
            child: Text(
              widget.emptyText ?? '未找到相关内容',
              style: const TextStyle(
                fontSize: 16,
                color: Color(0xFF9CA3AF),
              ),
            ),
          );
        }
        
        if (widget.itemBuilder == null) {
          return ListView.builder(
            itemCount: results.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(results[index].toString()),
              );
            },
          );
        }
        
        return ListView.builder(
          itemCount: results.length,
          itemBuilder: (context, index) {
            return widget.itemBuilder!(results[index]);
          },
        );
      }),
    );
  }
}

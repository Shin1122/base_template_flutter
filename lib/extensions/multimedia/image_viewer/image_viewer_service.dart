library;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:photo_view/photo_view.dart';

class ImageViewerService extends GetxService {
  Future<void> showImage(
    String imageUrl, {
    String? heroTag,
    String? title,
  }) async {
    await Get.to(
      () => _ImageViewerPage(
        imageUrl: imageUrl,
        heroTag: heroTag,
        title: title,
      ),
      transition: Transition.fade,
    );
  }
  
  Future<void> showImages(
    List<String> imageUrls, {
    int initialIndex = 0,
    String? title,
  }) async {
    await Get.to(
      () => _GalleryViewerPage(
        imageUrls: imageUrls,
        initialIndex: initialIndex,
        title: title,
      ),
      transition: Transition.fade,
    );
  }
}

class _ImageViewerPage extends StatelessWidget {
  final String imageUrl;
  final String? heroTag;
  final String? title;
  
  const _ImageViewerPage({
    required this.imageUrl,
    this.heroTag,
    this.title,
  });
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: title != null ? Text(title!) : null,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: heroTag != null
            ? Hero(
                tag: heroTag!,
                child: _buildPhotoView(),
              )
            : _buildPhotoView(),
      ),
    );
  }
  
  Widget _buildPhotoView() {
    return PhotoView(
      imageProvider: NetworkImage(imageUrl),
      minScale: PhotoViewComputedScale.contained,
      maxScale: PhotoViewComputedScale.covered * 3,
      initialScale: PhotoViewComputedScale.contained,
      backgroundDecoration: const BoxDecoration(color: Colors.black),
      loadingBuilder: (context, event) {
        return Center(
          child: CircularProgressIndicator(
            value: event?.expectedTotalBytes != null
                ? event!.cumulativeBytesLoaded / event.expectedTotalBytes!
                : null,
            color: Colors.white,
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return const Center(
          child: Icon(Icons.error, color: Colors.white, size: 48),
        );
      },
    );
  }
}

class _GalleryViewerPage extends StatefulWidget {
  final List<String> imageUrls;
  final int initialIndex;
  final String? title;
  
  const _GalleryViewerPage({
    required this.imageUrls,
    this.initialIndex = 0,
    this.title,
  });
  
  @override
  State<_GalleryViewerPage> createState() => _GalleryViewerPageState();
}

class _GalleryViewerPageState extends State<_GalleryViewerPage> {
  late PageController _pageController;
  late int _currentIndex;
  
  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
  }
  
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(widget.title ?? '${_currentIndex + 1}/${widget.imageUrls.length}'),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
      ),
      body: PageView.builder(
        controller: _pageController,
        itemCount: widget.imageUrls.length,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        itemBuilder: (context, index) {
          return PhotoView(
            imageProvider: NetworkImage(widget.imageUrls[index]),
            minScale: PhotoViewComputedScale.contained,
            maxScale: PhotoViewComputedScale.covered * 3,
            initialScale: PhotoViewComputedScale.contained,
            backgroundDecoration: const BoxDecoration(color: Colors.black),
            loadingBuilder: (context, event) {
              return Center(
                child: CircularProgressIndicator(
                  value: event?.expectedTotalBytes != null
                      ? event!.cumulativeBytesLoaded / event.expectedTotalBytes!
                      : null,
                  color: Colors.white,
                ),
              );
            },
          );
        },
      ),
    );
  }
}

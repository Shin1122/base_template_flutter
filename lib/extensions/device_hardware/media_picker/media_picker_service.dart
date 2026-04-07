library;

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:get/get.dart';

enum MediaSource {
  camera,
  gallery,
}

enum ImageCropStyle {
  circle,
  rectangle,
  square,
}

class MediaPickerService extends GetxService {
  final ImagePicker _picker = ImagePicker();
  
  Future<File?> pickImage({
    MediaSource source = MediaSource.gallery,
    int? imageQuality,
    int? maxWidth,
    int? maxHeight,
  }) async {
    try {
      final XFile? image = await _picker.pickImage(
        source: source == MediaSource.camera
            ? ImageSource.camera
            : ImageSource.gallery,
        imageQuality: imageQuality,
        maxWidth: maxWidth?.toDouble(),
        maxHeight: maxHeight?.toDouble(),
      );
      
      if (image != null) {
        return File(image.path);
      }
      return null;
    } catch (e) {
      print('[MediaPicker] Error picking image: $e');
      return null;
    }
  }
  
  Future<File?> pickAndCropImage({
    MediaSource source = MediaSource.gallery,
    ImageCropStyle cropStyle = ImageCropStyle.rectangle,
    int? imageQuality,
    int? maxWidth,
    int? maxHeight,
  }) async {
    final image = await pickImage(
      source: source,
      imageQuality: imageQuality,
      maxWidth: maxWidth,
      maxHeight: maxHeight,
    );
    
    if (image == null) return null;
    
    return await cropImage(image, cropStyle: cropStyle);
  }
  
  Future<File?> cropImage(
    File imageFile, {
    ImageCropStyle cropStyle = ImageCropStyle.rectangle,
  }) async {
    try {
      CropAspectRatio? aspectRatio;
      CropStyle style = CropStyle.rectangle;
      
      switch (cropStyle) {
        case ImageCropStyle.circle:
          style = CropStyle.circle;
          break;
        case ImageCropStyle.square:
          aspectRatio = const CropAspectRatio(ratioX: 1, ratioY: 1);
          break;
        case ImageCropStyle.rectangle:
          aspectRatio = const CropAspectRatio(ratioX: 4, ratioY: 3);
          break;
      }
      
      final croppedFile = await ImageCropper().cropImage(
        sourcePath: imageFile.path,
        aspectRatio: aspectRatio,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: '裁剪图片',
            toolbarColor: Colors.blue,
            toolbarWidgetColor: Colors.white,
            initAspectRatio: CropAspectRatioPreset.original,
            lockAspectRatio: false,
            cropStyle: style,
          ),
          IOSUiSettings(
            title: '裁剪图片',
            cropStyle: style,
          ),
        ],
      );
      
      if (croppedFile != null) {
        return File(croppedFile.path);
      }
      return null;
    } catch (e) {
      print('[MediaPicker] Error cropping image: $e');
      return null;
    }
  }
  
  Future<List<File>> pickMultiImages({
    int? imageQuality,
    int? maxWidth,
    int? maxHeight,
  }) async {
    try {
      final List<XFile> images = await _picker.pickMultiImage(
        imageQuality: imageQuality,
        maxWidth: maxWidth?.toDouble(),
        maxHeight: maxHeight?.toDouble(),
      );
      
      return images.map((xFile) => File(xFile.path)).toList();
    } catch (e) {
      print('[MediaPicker] Error picking multiple images: $e');
      return [];
    }
  }
  
  Future<File?> pickVideo({
    MediaSource source = MediaSource.gallery,
    int? maxDuration,
  }) async {
    try {
      final XFile? video = await _picker.pickVideo(
        source: source == MediaSource.camera
            ? ImageSource.camera
            : ImageSource.gallery,
        maxDuration: maxDuration != null
            ? Duration(seconds: maxDuration)
            : null,
      );
      
      if (video != null) {
        return File(video.path);
      }
      return null;
    } catch (e) {
      print('[MediaPicker] Error picking video: $e');
      return null;
    }
  }
  
  Future<void> showImageSourceDialog({
    required Function(File) onImagePicked,
    bool enableCrop = false,
    ImageCropStyle cropStyle = ImageCropStyle.rectangle,
  }) async {
    await Get.dialog(
      AlertDialog(
        title: const Text('选择图片来源'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('拍照'),
              onTap: () async {
                Get.back();
                final image = enableCrop
                    ? await pickAndCropImage(
                        source: MediaSource.camera,
                        cropStyle: cropStyle,
                      )
                    : await pickImage(source: MediaSource.camera);
                if (image != null) {
                  onImagePicked(image);
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('从相册选择'),
              onTap: () async {
                Get.back();
                final image = enableCrop
                    ? await pickAndCropImage(
                        source: MediaSource.gallery,
                        cropStyle: cropStyle,
                      )
                    : await pickImage(source: MediaSource.gallery);
                if (image != null) {
                  onImagePicked(image);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

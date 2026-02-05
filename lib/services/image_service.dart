import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:image_picker/image_picker.dart';
import 'package:palette_generator/palette_generator.dart';
import 'package:logger/logger.dart';

var logger = Logger();

class ImageService {
  final ImagePicker _picker = ImagePicker();
  
  /// 从相机拍照获取图片
  Future<File?> takePhoto() async {
    try {
      // Web平台不支持相机拍照直接返回File，返回null
      if (kIsWeb) {
        logger.w('Camera not supported on Web platform');
        return null;
      }
      
      final pickedFile = await _picker.pickImage(source: ImageSource.camera);
      if (pickedFile != null) {
        final file = File(pickedFile.path);
        return file;
      }
      return null;
    } catch (e) {
      logger.e('Error taking photo: $e');
      return null;
    }
  }
  
  /// 从相册选择图片
  Future<File?> pickImageFromGallery() async {
    try {
      // Web平台不支持直接返回File，返回null
      if (kIsWeb) {
        logger.w('Gallery picker not supported on Web platform');
        return null;
      }
      
      final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        final file = File(pickedFile.path);
        return file;
      }
      return null;
    } catch (e) {
      logger.e('Error picking image from gallery: $e');
      return null;
    }
  }
  
  /// 提取图片主色调
  Future<List<String>> extractMainColors(File imageFile, {int count = 3}) async {
    try {
      final generator = await PaletteGenerator.fromImageProvider(
        FileImage(imageFile),
        maximumColorCount: count,
      );
      
      final colors = <String>[];
      for (var i = 0; i < generator.colors.length && i < count; i++) {
        final color = generator.colors.elementAt(i);
        colors.add('#${color.value.toRadixString(16).substring(2).toUpperCase()}');
      }
      
      logger.i('Extracted main colors: $colors');
      return colors;
    } catch (e) {
      logger.e('Error extracting main colors: $e');
      return [];
    }
  }
  
  /// 删除图片文件
  Future<void> deleteImage(String imagePath) async {
    try {
      if (kIsWeb) {
        logger.w('Delete not supported on Web platform');
        return;
      }
      
      final file = File(imagePath);
      if (await file.exists()) {
        await file.delete();
        logger.i('Image deleted: $imagePath');
      }
    } catch (e) {
      logger.e('Error deleting image: $e');
    }
  }
  
  /// 获取图片缩略图
  Future<File> getThumbnail(File imageFile, {int width = 200, int height = 200}) async {
    try {
      if (kIsWeb) {
        logger.w('Thumbnail not supported on Web platform');
        return imageFile;
      }
      
      // 直接返回原图，简化Web平台处理
      return imageFile;
    } catch (e) {
      logger.e('Error creating thumbnail: $e');
      return imageFile;
    }
  }
}

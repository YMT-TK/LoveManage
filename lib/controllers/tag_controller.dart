import 'package:get/get.dart';
import 'package:logger/logger.dart';
import '../models/tag_model.dart';
import '../services/hive_service.dart';

var logger = Logger();

class TagController extends GetxController {
  final HiveService _hiveService = HiveService();
  
  var tags = <TagModel>[].obs;
  var isLoading = false.obs;
  
  @override
  void onInit() {
    super.onInit();
    loadTags();
  }
  
  /// 加载所有标签
  Future<void> loadTags() async {
    isLoading.value = true;
    try {
      final box = _hiveService.tagsBox;
      tags.value = box.values.toList();
      logger.i('Loaded ${tags.length} tags');
      
      // 如果没有标签，初始化预设标签
      if (tags.isEmpty) {
        await _initPresetTags();
      }
    } catch (e) {
      logger.e('Error loading tags: $e');
    } finally {
      isLoading.value = false;
    }
  }
  
  /// 初始化预设标签
  Future<void> _initPresetTags() async {
    try {
      final presetTags = [
        // 季节标签
        TagModel(id: 'season_spring', name: '春季', category: '季节', color: '#4CAF50', isPreset: true),
        TagModel(id: 'season_summer', name: '夏季', category: '季节', color: '#FF9800', isPreset: true),
        TagModel(id: 'season_autumn', name: '秋季', category: '季节', color: '#FF5722', isPreset: true),
        TagModel(id: 'season_winter', name: '冬季', category: '季节', color: '#2196F3', isPreset: true),
        
        // 样式标签
        TagModel(id: 'style_casual', name: '休闲', category: '样式', color: '#9C27B0', isPreset: true),
        TagModel(id: 'style_formal', name: '正式', category: '样式', color: '#673AB7', isPreset: true),
        TagModel(id: 'style_sporty', name: '运动', category: '样式', color: '#00BCD4', isPreset: true),
        
        // 保管位置标签
        TagModel(id: 'location_closet', name: '衣柜', category: '保管位置', color: '#3F51B5', isPreset: true),
        TagModel(id: 'location_drawer', name: '抽屉', category: '保管位置', color: '#E91E63', isPreset: true),
        TagModel(id: 'location_shelf', name: '书架', category: '保管位置', color: '#8BC34A', isPreset: true),
        TagModel(id: 'location_box', name: '箱子', category: '保管位置', color: '#FFC107', isPreset: true),
        
        // 使用频率标签
        TagModel(id: 'frequency_daily', name: '每天', category: '使用频率', color: '#009688', isPreset: true),
        TagModel(id: 'frequency_weekly', name: '每周', category: '使用频率', color: '#795548', isPreset: true),
        TagModel(id: 'frequency_monthly', name: '每月', category: '使用频率', color: '#607D8B', isPreset: true),
        TagModel(id: 'frequency_rarely', name: '很少', category: '使用频率', color: '#9E9E9E', isPreset: true),
        
        // 物品状态标签
        TagModel(id: 'status_new', name: '全新', category: '物品状态', color: '#4CAF50', isPreset: true),
        TagModel(id: 'status_used', name: '使用过', category: '物品状态', color: '#FF9800', isPreset: true),
        TagModel(id: 'status_damaged', name: '损坏', category: '物品状态', color: '#F44336', isPreset: true),
      ];
      
      final box = _hiveService.tagsBox;
      for (final tag in presetTags) {
        await box.add(tag);
      }
      
      tags.value = box.values.toList();
      logger.i('Initialized ${presetTags.length} preset tags');
    } catch (e) {
      logger.e('Error initializing preset tags: $e');
    }
  }
  
  /// 添加新标签
  Future<void> addTag(TagModel tag) async {
    try {
      final box = _hiveService.tagsBox;
      await box.add(tag);
      tags.add(tag);
      logger.i('Added tag: ${tag.name}');
    } catch (e) {
      logger.e('Error adding tag: $e');
      rethrow;
    }
  }
  
  /// 更新标签
  Future<void> updateTag(TagModel tag) async {
    try {
      final box = _hiveService.tagsBox;
      final index = box.values.toList().indexWhere((t) => t.id == tag.id);
      if (index != -1) {
        await box.putAt(index, tag);
        final localIndex = tags.indexWhere((t) => t.id == tag.id);
        if (localIndex != -1) {
          tags[localIndex] = tag;
        }
        logger.i('Updated tag: ${tag.name}');
      }
    } catch (e) {
      logger.e('Error updating tag: $e');
      rethrow;
    }
  }
  
  /// 删除标签
  Future<void> deleteTag(String tagId) async {
    try {
      final box = _hiveService.tagsBox;
      final tag = tags.firstWhereOrNull((t) => t.id == tagId);
      
      // 预设标签不能删除
      if (tag?.isPreset == true) {
        logger.w('Cannot delete preset tag: $tagId');
        return;
      }
      
      final index = box.values.toList().indexWhere((t) => t.id == tagId);
      if (index != -1) {
        await box.deleteAt(index);
        tags.removeWhere((t) => t.id == tagId);
        logger.i('Deleted tag: $tagId');
      }
    } catch (e) {
      logger.e('Error deleting tag: $e');
      rethrow;
    }
  }
  
  /// 根据分类获取标签
  List<TagModel> getTagsByCategory(String category) {
    return tags.where((tag) => tag.category == category).toList();
  }
  
  /// 获取所有分类
  List<String> getAllCategories() {
    return tags.map((tag) => tag.category).toSet().toList();
  }
  
  /// 根据ID获取标签
  TagModel? getTagById(String tagId) {
    return tags.firstWhereOrNull((tag) => tag.id == tagId);
  }
}

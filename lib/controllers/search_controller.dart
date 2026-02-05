import 'package:get/get.dart';
import 'package:logger/logger.dart';
import '../models/item_model.dart';
import '../controllers/item_controller.dart';

var logger = Logger();

class SearchController extends GetxController {
  final ItemController _itemController = Get.find<ItemController>();
  
  var searchResults = <ItemModel>[].obs;
  var searchKeyword = ''.obs;
  var selectedTags = <String>[].obs;
  var selectedColor = ''.obs;
  var similarityThreshold = 0.7.obs;
  var isSearching = false.obs;
  
  /// 执行搜索
  void performSearch() {
    isSearching.value = true;
    
    try {
      // 将RxList转换为普通List进行操作
      var results = List<ItemModel>.from(_itemController.items);
      
      // 关键词搜索
      if (searchKeyword.value.isNotEmpty) {
        results = results.where((item) => 
          item.name.toLowerCase().contains(searchKeyword.value.toLowerCase()) ||
          item.brand.toLowerCase().contains(searchKeyword.value.toLowerCase()) ||
          item.notes?.toLowerCase().contains(searchKeyword.value.toLowerCase()) == true
        ).toList();
      }
      
      // 标签筛选
      if (selectedTags.isNotEmpty) {
        results = results.where((item) => 
          selectedTags.every((tag) => item.tags.contains(tag))
        ).toList();
      }
      
      // 颜色搜索
      if (selectedColor.value.isNotEmpty) {
        results = results.where((item) => 
          _isColorMatch(item.mainColors, selectedColor.value, similarityThreshold.value)
        ).toList();
      }
      
      searchResults.assignAll(results);
      logger.i('Search completed: ${results.length} results found');
    } catch (e) {
      logger.e('Error performing search: $e');
    } finally {
      isSearching.value = false;
    }
  }
  
  /// 检查颜色是否匹配
  bool _isColorMatch(List<String> itemColors, String targetColor, double threshold) {
    if (itemColors.isEmpty) return false;
    
    final targetRgb = _hexToRgb(targetColor);
    if (targetRgb == null) return false;
    
    for (final color in itemColors) {
      final itemRgb = _hexToRgb(color);
      if (itemRgb != null) {
        final similarity = _calculateColorSimilarity(targetRgb, itemRgb);
        if (similarity >= threshold) {
          return true;
        }
      }
    }
    
    return false;
  }
  
  /// 将十六进制颜色转换为RGB值
  (int, int, int)? _hexToRgb(String hexColor) {
    try {
      final hex = hexColor.replaceAll('#', '');
      if (hex.length != 6) return null;
      
      final r = int.parse(hex.substring(0, 2), radix: 16);
      final g = int.parse(hex.substring(2, 4), radix: 16);
      final b = int.parse(hex.substring(4, 6), radix: 16);
      
      return (r, g, b);
    } catch (e) {
      logger.e('Error converting hex to RGB: $e');
      return null;
    }
  }
  
  /// 计算颜色相似度（基于欧几里得距离）
  double _calculateColorSimilarity((int, int, int) rgb1, (int, int, int) rgb2) {
    final rDiff = rgb1.$1 - rgb2.$1;
    final gDiff = rgb1.$2 - rgb2.$2;
    final bDiff = rgb1.$3 - rgb2.$3;
    
    // 计算欧几里得距离
    final distance = (rDiff * rDiff + gDiff * gDiff + bDiff * bDiff) / (255 * 255 * 3);
    
    // 转换为相似度（0-1，1表示完全相同）
    return 1.0 - distance;
  }
  
  /// 清除所有搜索条件
  void clearSearch() {
    searchKeyword.value = '';
    selectedTags.clear();
    selectedColor.value = '';
    similarityThreshold.value = 0.7;
    searchResults.clear();
  }
  
  /// 添加标签
  void addTag(String tagId) {
    if (!selectedTags.contains(tagId)) {
      selectedTags.add(tagId);
      performSearch();
    }
  }
  
  /// 移除标签
  void removeTag(String tagId) {
    selectedTags.remove(tagId);
    performSearch();
  }
  
  /// 设置颜色
  void setColor(String color) {
    selectedColor.value = color;
    performSearch();
  }
  
  /// 设置相似度阈值
  void setSimilarityThreshold(double value) {
    similarityThreshold.value = value;
    performSearch();
  }
}

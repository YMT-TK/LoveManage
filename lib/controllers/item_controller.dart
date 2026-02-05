import 'package:get/get.dart';
import 'package:logger/logger.dart';
import '../models/item_model.dart';
import '../services/hive_service.dart';

var logger = Logger();

class ItemController extends GetxController {
  final HiveService _hiveService = HiveService();
  
  var items = <ItemModel>[].obs;
  var isLoading = false.obs;
  
  @override
  void onInit() {
    super.onInit();
    loadItems();
  }
  
  /// 加载所有物品
  Future<void> loadItems() async {
    isLoading.value = true;
    try {
      final box = _hiveService.itemsBox;
      items.value = box.values.where((item) => !item.isDeleted).toList();
      logger.i('Loaded ${items.length} items');
    } catch (e) {
      logger.e('Error loading items: $e');
    } finally {
      isLoading.value = false;
    }
  }
  
  /// 添加新物品
  Future<void> addItem(ItemModel item) async {
    try {
      final box = _hiveService.itemsBox;
      await box.add(item);
      items.add(item);
      logger.i('Added item: ${item.name}');
    } catch (e) {
      logger.e('Error adding item: $e');
      rethrow;
    }
  }
  
  /// 更新物品
  Future<void> updateItem(ItemModel item) async {
    try {
      final box = _hiveService.itemsBox;
      final index = box.values.toList().indexWhere((i) => i.id == item.id);
      if (index != -1) {
        await box.putAt(index, item);
        final localIndex = items.indexWhere((i) => i.id == item.id);
        if (localIndex != -1) {
          items[localIndex] = item;
        }
        logger.i('Updated item: ${item.name}');
      }
    } catch (e) {
      logger.e('Error updating item: $e');
      rethrow;
    }
  }
  
  /// 删除物品（逻辑删除）
  Future<void> deleteItem(String itemId) async {
    try {
      final box = _hiveService.itemsBox;
      final index = box.values.toList().indexWhere((item) => item.id == itemId);
      if (index != -1) {
        final item = box.getAt(index);
        if (item != null) {
          item.isDeleted = true;
          item.updatedAt = DateTime.now();
          await box.putAt(index, item);
          items.removeWhere((i) => i.id == itemId);
          logger.i('Deleted item: ${item.name}');
        }
      }
    } catch (e) {
      logger.e('Error deleting item: $e');
      rethrow;
    }
  }
  
  /// 物理删除物品
  Future<void> permanentlyDeleteItem(String itemId) async {
    try {
      final box = _hiveService.itemsBox;
      final index = box.values.toList().indexWhere((item) => item.id == itemId);
      if (index != -1) {
        await box.deleteAt(index);
        items.removeWhere((i) => i.id == itemId);
        logger.i('Permanently deleted item with id: $itemId');
      }
    } catch (e) {
      logger.e('Error permanently deleting item: $e');
      rethrow;
    }
  }
  
  /// 恢复已删除物品
  Future<void> restoreItem(String itemId) async {
    try {
      final box = _hiveService.itemsBox;
      final index = box.values.toList().indexWhere((item) => item.id == itemId);
      if (index != -1) {
        final item = box.getAt(index);
        if (item != null) {
          item.isDeleted = false;
          item.updatedAt = DateTime.now();
          await box.putAt(index, item);
          items.add(item);
          logger.i('Restored item: ${item.name}');
        }
      }
    } catch (e) {
      logger.e('Error restoring item: $e');
      rethrow;
    }
  }
  
  /// 根据ID获取物品
  ItemModel? getItemById(String itemId) {
    return items.firstWhereOrNull((item) => item.id == itemId);
  }
  
  /// 根据标签筛选物品
  List<ItemModel> getItemsByTags(List<String> tags) {
    if (tags.isEmpty) return items;
    return items.where((item) => item.tags.any((tag) => tags.contains(tag))).toList();
  }
  
  /// 根据关键词搜索物品
  List<ItemModel> searchItems(String keyword) {
    if (keyword.isEmpty) return items;
    final lowerKeyword = keyword.toLowerCase();
    return items.where((item) => 
      item.name.toLowerCase().contains(lowerKeyword) ||
      item.brand.toLowerCase().contains(lowerKeyword) ||
      item.notes?.toLowerCase().contains(lowerKeyword) == true
    ).toList();
  }
}

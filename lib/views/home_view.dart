import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/item_controller.dart';
import '../models/item_model.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final ItemController controller = Get.put(ItemController());
  String _selectedCategory = '全部';
  String? _selectedNavIcon;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 搜索栏
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              autofocus: false,
                              focusNode: FocusNode(),
                              decoration: const InputDecoration(
                                hintText: '搜索物品',
                                border: InputBorder.none,
                                contentPadding:
                                    EdgeInsets.symmetric(horizontal: 16),
                              ),
                              onTap: () {
                                Get.toNamed('/search');
                              },
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.search),
                            onPressed: () {
                              Get.toNamed('/search');
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    width: 56,
                    height: 56,
                    decoration: const BoxDecoration(
                      color: Color.fromRGBO(156, 39, 176, 1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.notifications, color: Colors.white),
                  ),
                ],
              ),
            ),

            // 顶部图标导航
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _buildNavIcon('药物类', Icons.medical_services_outlined),
                  _buildNavIcon('衣物类', Icons.checkroom_outlined),
                  _buildNavIcon('鞋子类', Icons.shopping_bag_outlined),
                  _buildNavIcon('电子产品类', Icons.devices_outlined),
                  _buildNavIcon('食品类', Icons.food_bank_outlined),
                  _buildNavIcon('厨具类', Icons.kitchen_outlined),
                  _buildNavIcon('日用品类', Icons.shopping_basket_outlined),
                  _buildNavIcon('书籍/文档类', Icons.book_outlined),
                  _buildNavIcon('化妆品/护肤品', Icons.spa_outlined),
                  _buildNavIcon('健身器材类', Icons.fitness_center_outlined),
                  _buildNavIcon('文具类', Icons.edit_outlined),
                  _buildNavIcon('饰品类', Icons.watch_outlined),
                  _buildNavIcon('家电类', Icons.tv_outlined),
                  _buildNavIcon('工具类', Icons.build_outlined),
                  _buildNavIcon('绿植类', Icons.local_florist_outlined),
                  _buildNavIcon('其他杂物', Icons.category_outlined),
                ],
              ),
            ),

            // 分类标签
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  _buildCategoryTag('全部'),
                  _buildCategoryTag('收藏'),
                  _buildCategoryTag('我的物品'),
                  _buildCategoryTag('最近添加'),
                ],
              ),
            ),

            // 物品列表标题
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _getTitleBySelection(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      // 重置所有选择
                      setState(() {
                        _selectedCategory = '全部';
                        _selectedNavIcon = null;
                      });
                    },
                    child: const Text(
                      '查看全部',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),

            // 物品列表
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }

                final filteredItems = _filterItems();

                if (filteredItems.isEmpty) {
                  return const Center(
                    child: Text(
                      '暂无物品',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  );
                }

                return GridView.builder(
                  padding: const EdgeInsets.all(16.0),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.75,
                  ),
                  itemCount: filteredItems.length,
                  itemBuilder: (context, index) {
                    final item = filteredItems[index];

                    return GestureDetector(
                      onTap: () {
                        Get.toNamed('/item/${item.id}',
                            arguments: {'id': item.id});
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // 物品图片
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.grey[800],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: item.imagePaths.isNotEmpty
                                  ? Image.file(
                                      File(item.imagePaths.first),
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                        return const Center(
                                          child: Icon(Icons.image,
                                              size: 48, color: Colors.grey),
                                        );
                                      },
                                    )
                                  : const Center(
                                      child: Icon(Icons.image,
                                          size: 48, color: Colors.grey),
                                    ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          // 物品名称
                          Text(
                            item.name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          // 物品描述
                          Text(
                            item.description,
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
      floatingActionButton: Container(
        width: 70,
        height: 70,
        decoration: const BoxDecoration(
          color: Color.fromRGBO(156, 39, 176, 1),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Color.fromRGBO(156, 39, 176, 0.5),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        child: FloatingActionButton(
          onPressed: () {
            _showCategorySelectionDialog();
          },
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: const Icon(Icons.add, size: 32),
        ),
      ),
    );
  }

  /// 根据选择获取标题
  String _getTitleBySelection() {
    if (_selectedNavIcon != null) {
      return _selectedNavIcon!;
    }
    switch (_selectedCategory) {
      case '全部':
        return '全部物品';
      case '收藏':
        return '我的收藏';
      case '我的物品':
        return '我的物品';
      case '最近添加':
        return '最近添加';
      default:
        return '我的物品';
    }
  }

  /// 根据选择过滤物品
  List<ItemModel> _filterItems() {
    var filteredItems = List<ItemModel>.from(controller.items);

    // 首先根据分类标签过滤
    filteredItems = _filterItemsByCategory(filteredItems);

    // 然后根据导航图标过滤
    if (_selectedNavIcon != null) {
      filteredItems = _filterItemsByNavIcon(filteredItems);
    }

    return filteredItems;
  }

  /// 根据分类过滤物品
  List<ItemModel> _filterItemsByCategory(List<ItemModel> items) {
    switch (_selectedCategory) {
      case '全部':
        return items;
      case '收藏':
        // 假设收藏的物品有特殊标记或标签
        return items.where((item) => item.tags.contains('收藏')).toList();
      case '我的物品':
        return items;
      case '最近添加':
        // 按创建时间排序，返回最近添加的物品
        return items..sort((a, b) => b.createdAt.compareTo(a.createdAt));
      default:
        return items;
    }
  }

  /// 根据导航图标过滤物品
  List<ItemModel> _filterItemsByNavIcon(List<ItemModel> items) {
    switch (_selectedNavIcon) {
      case '药物类':
        return items.where((item) => item.category == '药物类').toList();
      case '衣物类':
        return items.where((item) => item.category == '衣物类').toList();
      case '鞋子类':
        return items.where((item) => item.category == '鞋子类').toList();
      case '电子产品类':
        return items.where((item) => item.category == '电子产品类').toList();
      case '食品类':
        return items.where((item) => item.category == '食品类').toList();
      case '厨具类':
        return items.where((item) => item.category == '厨具类').toList();
      case '日用品类':
        return items.where((item) => item.category == '日用品类').toList();
      case '书籍/文档类':
        return items.where((item) => item.category == '书籍/文档类').toList();
      case '化妆品/护肤品':
        return items.where((item) => item.category == '化妆品/护肤品').toList();
      case '健身器材类':
        return items.where((item) => item.category == '健身器材类').toList();
      case '文具类':
        return items.where((item) => item.category == '文具类').toList();
      case '饰品类':
        return items.where((item) => item.category == '饰品类').toList();
      case '家电类':
        return items.where((item) => item.category == '家电类').toList();
      case '工具类':
        return items.where((item) => item.category == '工具类').toList();
      case '绿植类':
        return items.where((item) => item.category == '绿植类').toList();
      case '其他杂物':
        return items.where((item) => item.category == '其他杂物').toList();
      default:
        return items;
    }
  }

  /// 构建导航图标
  Widget _buildNavIcon(String label, IconData icon) {
    final isSelected = _selectedNavIcon == label;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedNavIcon = isSelected ? null : label;
          // 如果选择了导航图标，重置分类标签选择
          if (_selectedNavIcon != null) {
            _selectedCategory = '全部';
          }
        });
      },
      child: Padding(
        padding: const EdgeInsets.only(right: 20),
        child: Column(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color.fromRGBO(213, 0, 249, 1)
                    : const Color.fromRGBO(156, 39, 176, 1),
                shape: BoxShape.circle,
                boxShadow: isSelected
                    ? [
                        const BoxShadow(
                          color: Color.fromRGBO(213, 0, 249, 0.5),
                          blurRadius: 8,
                          spreadRadius: 2,
                        ),
                      ]
                    : [],
              ),
              child: Icon(icon, color: Colors.white),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected
                    ? const Color.fromRGBO(213, 0, 249, 1)
                    : Colors.white,
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 构建分类标签
  Widget _buildCategoryTag(String label) {
    final isActive = _selectedCategory == label;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedCategory = label;
          // 如果选择了分类标签，重置导航图标选择
          _selectedNavIcon = null;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isActive
              ? const Color.fromRGBO(156, 39, 176, 1)
              : Colors.grey[800],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  /// 显示物品种类选择弹窗
  void _showCategorySelectionDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('选择物品种类'),
          content: SizedBox(
            width: double.maxFinite,
            height: 400,
            child: GridView.count(
              crossAxisCount: 3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildCategoryOption(
                    '药物类', Icons.medical_services_outlined, dialogContext),
                _buildCategoryOption(
                    '衣物类', Icons.checkroom_outlined, dialogContext),
                _buildCategoryOption(
                    '鞋子类', Icons.shopping_bag_outlined, dialogContext),
                _buildCategoryOption(
                    '电子产品类', Icons.devices_outlined, dialogContext),
                _buildCategoryOption(
                    '食品类', Icons.food_bank_outlined, dialogContext),
                _buildCategoryOption(
                    '厨具类', Icons.kitchen_outlined, dialogContext),
                _buildCategoryOption(
                    '日用品类', Icons.shopping_basket_outlined, dialogContext),
                _buildCategoryOption(
                    '书籍/文档类', Icons.book_outlined, dialogContext),
                _buildCategoryOption(
                    '化妆品/护肤品', Icons.spa_outlined, dialogContext),
                _buildCategoryOption(
                    '健身器材类', Icons.fitness_center_outlined, dialogContext),
                _buildCategoryOption('文具类', Icons.edit_outlined, dialogContext),
                _buildCategoryOption(
                    '饰品类', Icons.watch_outlined, dialogContext),
                _buildCategoryOption('家电类', Icons.tv_outlined, dialogContext),
                _buildCategoryOption(
                    '工具类', Icons.build_outlined, dialogContext),
                _buildCategoryOption(
                    '绿植类', Icons.local_florist_outlined, dialogContext),
                _buildCategoryOption(
                    '其他杂物', Icons.category_outlined, dialogContext),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('取消'),
            ),
          ],
        );
      },
    );
  }

  /// 构建分类选项
  Widget _buildCategoryOption(
      String category, IconData icon, BuildContext dialogContext) {
    return GestureDetector(
      onTap: () {
        // 先关闭对话框，然后导航到添加物品页面
        Navigator.pop(dialogContext);
        Get.toNamed('/add-item', arguments: {'category': category});
      },
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          color: Colors.grey[800],
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: const Color.fromRGBO(156, 39, 176, 1), size: 30),
            const SizedBox(height: 6),
            Container(
              height: 28,
              child: Text(
                category,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white, fontSize: 11),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                softWrap: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

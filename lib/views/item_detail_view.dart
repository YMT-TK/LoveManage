import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../controllers/item_controller.dart';
import '../controllers/tag_controller.dart';
import '../models/item_model.dart';

class ItemDetailView extends StatelessWidget {
  final String itemId;

  const ItemDetailView({super.key, required this.itemId});

  @override
  Widget build(BuildContext context) {
    final ItemController itemController = Get.find<ItemController>();
    final TagController tagController = Get.put(TagController());

    final item = itemController.getItemById(itemId);

    if (item == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('物品详情')),
        body: const Center(child: Text('物品不存在')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(item.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              // 跳转到编辑页面
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () {
              _showDeleteDialog(context, item, itemController);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 物品图片
            _buildImageGallery(item),

            // 主色调
            if (item.mainColors.isNotEmpty) _buildMainColors(item),

            // 基本信息
            _buildBasicInfo(item),

            // 标签
            _buildTags(item, tagController),

            // 位置信息
            _buildLocationInfo(item),

            // 数量信息
            _buildQuantityInfo(item),

            // 分类信息
            _buildCategoryInfo(item),

            // 特有属性
            if (item.specialProperties.isNotEmpty)
              _buildSpecialProperties(item),

            // 期限信息
            if (item.expiryDate != null) _buildExpiryInfo(item),

            // 备注
            if (item.notes != null && item.notes!.isNotEmpty) _buildNotes(item),
          ],
        ),
      ),
    );
  }

  /// 构建图片画廊
  Widget _buildImageGallery(ItemModel item) {
    return SizedBox(
      height: 250,
      child: PageView.builder(
        itemCount: item.imagePaths.length,
        itemBuilder: (context, index) {
          return Image.file(
            File(item.imagePaths[index]),
            fit: BoxFit.cover,
            width: double.infinity,
          );
        },
      ),
    );
  }

  /// 构建主色调显示
  Widget _buildMainColors(ItemModel item) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('主色调',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: item.mainColors.length,
              itemBuilder: (context, index) {
                return Container(
                  width: 40,
                  height: 40,
                  margin: const EdgeInsets.only(right: 10),
                  decoration: BoxDecoration(
                    color: Color(int.parse(item.mainColors[index].substring(1),
                            radix: 16) +
                        0xFF000000),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// 构建基本信息
  Widget _buildBasicInfo(ItemModel item) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.name,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                '¥${item.price.toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 20, color: Colors.purple),
              ),
              const SizedBox(width: 16),
              Text(
                item.brand,
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '购买日期: ${DateFormat('yyyy-MM-dd').format(item.purchaseDate)}',
            style: const TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  /// 构建标签列表
  Widget _buildTags(ItemModel item, TagController tagController) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('标签',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final tagId in item.tags)
                _buildTagChip(tagId, tagController),
            ],
          ),
        ],
      ),
    );
  }

  /// 构建单个标签Chip
  Widget _buildTagChip(String tagId, TagController tagController) {
    final tag = tagController.getTagById(tagId);
    if (tag == null) return const SizedBox.shrink();

    return Chip(
      label: Text(tag.name),
      backgroundColor:
          Color(int.parse(tag.color.substring(1), radix: 16) + 0xFF000000),
      labelStyle: const TextStyle(color: Colors.white),
    );
  }

  /// 构建位置信息
  Widget _buildLocationInfo(ItemModel item) {
    return Card(
      margin: const EdgeInsets.all(16.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('保管位置',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            Text(item.location),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                // 迁移位置
              },
              icon: const Icon(Icons.location_on),
              label: const Text('迁移位置'),
            ),
          ],
        ),
      ),
    );
  }

  /// 构建期限信息
  Widget _buildExpiryInfo(ItemModel item) {
    if (item.expiryDate == null) return const SizedBox.shrink();

    final isExpired = item.expiryDate!.isBefore(DateTime.now());

    return Card(
      margin: const EdgeInsets.all(16.0),
      color: isExpired ? Colors.red.withOpacity(0.1) : null,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('期限信息',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            Row(
              children: [
                Text(
                  '${item.expiryType ?? '保质期'}: ${DateFormat('yyyy-MM-dd').format(item.expiryDate!)}',
                  style: TextStyle(
                    color: isExpired ? Colors.red : null,
                    fontWeight: isExpired ? FontWeight.bold : null,
                  ),
                ),
                const SizedBox(width: 8),
                if (isExpired)
                  const Text('已过期',
                      style: TextStyle(
                          color: Colors.red, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                // 修改期限
              },
              icon: const Icon(Icons.calendar_today),
              label: const Text('修改期限'),
            ),
          ],
        ),
      ),
    );
  }

  /// 构建备注信息
  Widget _buildNotes(ItemModel item) {
    if (item.notes == null || item.notes!.isEmpty)
      return const SizedBox.shrink();

    return Card(
      margin: const EdgeInsets.all(16.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('备注',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            Text(item.notes!),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                // 修改备注
              },
              icon: const Icon(Icons.edit_note),
              label: const Text('修改备注'),
            ),
          ],
        ),
      ),
    );
  }

  /// 显示删除对话框
  void _showDeleteDialog(
      BuildContext context, ItemModel item, ItemController itemController) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('删除物品'),
          content: const Text('确定要删除这个物品吗？删除后可以在回收站中恢复。'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('取消'),
            ),
            TextButton(
              onPressed: () async {
                await itemController.deleteItem(item.id);
                Navigator.pop(context);
                Get.back();
                Get.snackbar('成功', '物品已删除');
              },
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('删除'),
            ),
          ],
        );
      },
    );
  }

  /// 构建数量信息
  Widget _buildQuantityInfo(ItemModel item) {
    return Card(
      margin: const EdgeInsets.all(16.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('数量信息',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            Text('数量: ${item.quantity}'),
          ],
        ),
      ),
    );
  }

  /// 构建分类信息
  Widget _buildCategoryInfo(ItemModel item) {
    return Card(
      margin: const EdgeInsets.all(16.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('分类信息',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            Text('类别: ${item.category}'),
          ],
        ),
      ),
    );
  }

  /// 构建物品属性
  Widget _buildSpecialProperties(ItemModel item) {
    return Card(
      margin: const EdgeInsets.all(16.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('物品属性',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 16),
            ...item.specialProperties.entries.map((entry) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 1,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 4, horizontal: 8),
                        decoration: BoxDecoration(
                          color: Colors.grey[800],
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          _getPropertyLabel(entry.key),
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 4, horizontal: 8),
                        decoration: BoxDecoration(
                          color: Colors.grey[900],
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          entry.value.toString(),
                          style: const TextStyle(fontSize: 14),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  /// 获取属性标签（中文）
  String _getPropertyLabel(String key) {
    // 属性键到中文标签的映射
    final labelMap = {
      // 药物类
      'productionDate': '生产日期',
      'expiryDate': '有效期至',
      'manufacturer': '生产厂家',
      'usageMethod': '服用方式',
      'indications': '适应症',
      'dosage': '剂量规格',
      'needRefrigeration': '是否需要冷藏',
      'remainingQuantity': '剩余数量',

      // 衣物类
      'season': '季节',
      'size': '尺码',
      'material': '材质',
      'color': '颜色',
      'washingMethod': '洗涤方式',
      'wearingFrequency': '穿着频率',

      // 鞋子类
      'shoeSize': '鞋码',
      'soleType': '鞋底类型',
      'wearingScene': '穿着场景',
      'isWaterproof': '是否防水',
      'maintenanceCycle': '保养周期',

      // 电子产品类
      'model': '型号',
      'serialNumber': '序列号',
      'warrantyPeriod': '保修期限',
      'chargingPort': '充电接口类型',
      'batteryHealth': '电池健康度',
      'systemVersion': '系统版本',
      'accessories': '配件清单',
      'repairRecords': '维修记录',

      // 食品类
      'shelfLife': '保质期',
      'storageCondition': '储存条件',
      'ingredients': '配料表',
      'isOpened': '是否开封',
      'openedShelfLife': '开封后保质期',
      'eatingMethod': '食用方式',

      // 厨具类
      'useScene': '使用场景',
      'canMicrowave': '是否可微波',
      'canDishwasher': '是否可洗碗机',
      'maintenanceMethod': '保养方式',
      'damageStatus': '损坏状态',

      // 日用品类
      'specification': '规格',
      'usageCycle': '使用周期',
      'hasReplaceableCore': '是否可替换芯',
      'openDate': '开封日期',
      'remainingAmount': '剩余用量',

      // 书籍/文档类
      'author': '作者/发行方',
      'isbn': 'ISBN/编号',
      'version': '版本',
      'pageCount': '页数/份数',
      'isBorrowed': '是否借阅',
      'borrower': '借阅人',
      'returnDate': '归还日期',
      'importance': '重要程度',

      // 化妆品/护肤品
      'skinType': '肤质适配',
      'usePart': '使用部位',

      // 健身器材类
      'fitnessUsageMethod': '使用方法',

      // 文具类
      'purpose': '用途',

      // 饰品类
      'isFragile': '是否易碎',
      'jewelryWearingFrequency': '佩戴频率',

      // 家电类
      'power': '功率',
      'capacity': '容量',
      'installationDate': '安装日期',
      'usageYears': '使用年限',
      'energyRating': '能耗等级',

      // 工具类
      'isInsulated': '是否绝缘',

      // 绿植类
      'variety': '品种',
      'growthHabit': '生长习性',
      'wateringCycle': '浇水周期',
      'fertilizingCycle': '施肥周期',
      'isToxic': '是否有毒',
      'pruningRecords': '修剪记录',
      'survivalStatus': '存活状态',

      // 其他杂物
      'customProperties': '自定义属性',
    };

    return labelMap[key] ?? key;
  }
}

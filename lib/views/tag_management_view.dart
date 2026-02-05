import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/tag_controller.dart';
import '../models/tag_model.dart';

class TagManagementView extends StatelessWidget {
  TagManagementView({super.key});
  
  final TagController _tagController = Get.put(TagController());
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('标签管理'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              _showAddTagDialog(context);
            },
          ),
        ],
      ),
      body: Obx(() {
        if (_tagController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        
        // 按分类分组标签
        final tagsByCategory = <String, List<TagModel>>{};
        for (final tag in _tagController.tags) {
          if (!tagsByCategory.containsKey(tag.category)) {
            tagsByCategory[tag.category] = [];
          }
          tagsByCategory[tag.category]!.add(tag);
        }
        
        return ListView.builder(
          itemCount: tagsByCategory.keys.length,
          itemBuilder: (context, index) {
            final category = tagsByCategory.keys.elementAt(index);
            final categoryTags = tagsByCategory[category]!;
            
            return ExpansionTile(
              title: Text(
                category,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              children: [
                for (final tag in categoryTags)
                  ListTile(
                    leading: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Color(int.parse(tag.color.substring(1), radix: 16) + 0xFF000000),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    title: Text(tag.name),
                    subtitle: Text(tag.isPreset ? '预设标签' : '自定义标签'),
                    trailing: tag.isPreset
                        ? null
                        : IconButton(
                            icon: const Icon(Icons.more_vert),
                            onPressed: () {
                              _showTagOptions(context, tag);
                            },
                          ),
                  ),
              ],
            );
          },
        );
      }),
    );
  }
  
  /// 显示添加标签对话框
  void _showAddTagDialog(BuildContext context) {
    final nameController = TextEditingController();
    final categoryController = TextEditingController();
    String selectedColor = '#4CAF50';
    
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('添加新标签'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: '标签名称'),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: categoryController,
                  decoration: const InputDecoration(labelText: '标签分类'),
                ),
                const SizedBox(height: 16),
                const Text('选择颜色'),
                const SizedBox(height: 8),
                SizedBox(
                  height: 40,
                  child: ListView(scrollDirection: Axis.horizontal, children: [
                    for (final color in ['#4CAF50', '#FF9800', '#FF5722', '#2196F3', '#9C27B0', '#673AB7', '#00BCD4', '#E91E63', '#3F51B5', '#FFC107'])
                      GestureDetector(
                        onTap: () {
                          selectedColor = color;
                        },
                        child: Container(
                          width: 30,
                          height: 30,
                          margin: const EdgeInsets.only(right: 8),
                          decoration: BoxDecoration(
                            color: Color(int.parse(color.substring(1), radix: 16) + 0xFF000000),
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                              color: selectedColor == color ? Colors.white : Colors.transparent,
                              width: 3,
                            ),
                          ),
                        ),
                      ),
                  ]),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('取消'),
            ),
            TextButton(
              onPressed: () async {
                if (nameController.text.isNotEmpty && categoryController.text.isNotEmpty) {
                  final tag = TagModel(
                    id: 'custom_${DateTime.now().millisecondsSinceEpoch}',
                    name: nameController.text,
                    category: categoryController.text,
                    color: selectedColor,
                    isPreset: false,
                  );
                  
                  await _tagController.addTag(tag);
                  Navigator.pop(context);
                }
              },
              child: const Text('保存'),
            ),
          ],
        );
      },
    );
  }
  
  /// 显示标签选项菜单
  void _showTagOptions(BuildContext context, TagModel tag) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.edit),
              title: const Text('编辑标签'),
              onTap: () {
                Navigator.pop(context);
                _showEditTagDialog(context, tag);
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete),
              title: const Text('删除标签'),
              textColor: Colors.red,
              onTap: () {
                Navigator.pop(context);
                _showDeleteTagDialog(context, tag);
              },
            ),
          ],
        );
      },
    );
  }
  
  /// 显示编辑标签对话框
  void _showEditTagDialog(BuildContext context, TagModel tag) {
    final nameController = TextEditingController(text: tag.name);
    final categoryController = TextEditingController(text: tag.category);
    String selectedColor = tag.color;
    
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('编辑标签'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: '标签名称'),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: categoryController,
                  decoration: const InputDecoration(labelText: '标签分类'),
                ),
                const SizedBox(height: 16),
                const Text('选择颜色'),
                const SizedBox(height: 8),
                SizedBox(
                  height: 40,
                  child: ListView(scrollDirection: Axis.horizontal, children: [
                    for (final color in ['#4CAF50', '#FF9800', '#FF5722', '#2196F3', '#9C27B0', '#673AB7', '#00BCD4', '#E91E63', '#3F51B5', '#FFC107'])
                      GestureDetector(
                        onTap: () {
                          selectedColor = color;
                        },
                        child: Container(
                          width: 30,
                          height: 30,
                          margin: const EdgeInsets.only(right: 8),
                          decoration: BoxDecoration(
                            color: Color(int.parse(color.substring(1), radix: 16) + 0xFF000000),
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                              color: selectedColor == color ? Colors.white : Colors.transparent,
                              width: 3,
                            ),
                          ),
                        ),
                      ),
                  ]),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('取消'),
            ),
            TextButton(
              onPressed: () async {
                if (nameController.text.isNotEmpty && categoryController.text.isNotEmpty) {
                  final updatedTag = TagModel(
                    id: tag.id,
                    name: nameController.text,
                    category: categoryController.text,
                    color: selectedColor,
                    isPreset: tag.isPreset,
                    createdAt: tag.createdAt,
                    updatedAt: DateTime.now(),
                  );
                  
                  await _tagController.updateTag(updatedTag);
                  Navigator.pop(context);
                }
              },
              child: const Text('保存'),
            ),
          ],
        );
      },
    );
  }
  
  /// 显示删除标签对话框
  void _showDeleteTagDialog(BuildContext context, TagModel tag) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('删除标签'),
          content: Text('确定要删除标签 "${tag.name}" 吗？'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('取消'),
            ),
            TextButton(
              onPressed: () async {
                await _tagController.deleteTag(tag.id);
                Navigator.pop(context);
              },
              child: const Text('删除'),
              style: TextButton.styleFrom(foregroundColor: Colors.red),
            ),
          ],
        );
      },
    );
  }
}

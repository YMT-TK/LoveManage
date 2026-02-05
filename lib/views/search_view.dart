import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/search_controller.dart' as custom;
import '../controllers/tag_controller.dart';
import '../views/item_detail_view.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});
  
  @override
  Widget build(BuildContext context) {
    final custom.SearchController _searchController = Get.put(custom.SearchController());
    final TagController _tagController = Get.put(TagController());
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('搜索物品'),
        actions: [
          IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () {
              _searchController.clearSearch();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // 搜索栏
          _buildSearchBar(context, _searchController),
          
          // 搜索选项卡
          DefaultTabController(
            length: 2,
            child: Column(
              children: [
                const TabBar(
                  tabs: [
                    Tab(text: '标签筛选'),
                    Tab(text: '颜色搜索'),
                  ],
                ),
                SizedBox(
                  height: 200,
                  child: TabBarView(
                    children: [
                      _buildTagFilter(context, _searchController, _tagController),
                      _buildColorSearch(context, _searchController),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // 搜索结果
          _buildSearchResults(context, _searchController),
        ],
      ),
    );
  }
  
  /// 构建搜索栏
  Widget _buildSearchBar(BuildContext context, custom.SearchController _searchController) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextField(
        decoration: InputDecoration(
          hintText: '搜索物品名称、品牌或备注...',
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          filled: true,
          fillColor: Colors.grey[800],
        ),
        onChanged: (value) {
          _searchController.searchKeyword.value = value;
          _searchController.performSearch();
        },
      ),
    );
  }
  
  /// 构建标签筛选
  Widget _buildTagFilter(BuildContext context, custom.SearchController _searchController, TagController _tagController) {
    return Obx(() {
      if (_tagController.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }
      
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('选择标签筛选', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  childAspectRatio: 2.5,
                ),
                itemCount: _tagController.tags.length,
                itemBuilder: (context, index) {
                  final tag = _tagController.tags[index];
                  final isSelected = _searchController.selectedTags.contains(tag.id);
                  
                  return FilterChip(
                    label: Text(tag.name),
                    backgroundColor: Color(int.parse(tag.color.substring(1), radix: 16) + 0xFF000000),
                    labelStyle: const TextStyle(color: Colors.white),
                    selected: isSelected,
                    selectedColor: Colors.purple,
                    onSelected: (selected) {
                      if (selected) {
                        _searchController.addTag(tag.id);
                      } else {
                        _searchController.removeTag(tag.id);
                      }
                    },
                  );
                },
              ),
            ),
          ],
        ),
      );
    });
  }
  
  /// 构建颜色搜索
  Widget _buildColorSearch(BuildContext context, custom.SearchController _searchController) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('选择颜色', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          
          // 颜色选择器
          _buildColorPicker(context, _searchController),
          
          const SizedBox(height: 16),
          
          // 相似度滑块
          _buildSimilaritySlider(context, _searchController),
        ],
      ),
    );
  }
  
  /// 构建颜色选择器
  Widget _buildColorPicker(BuildContext context, custom.SearchController _searchController) {
    // 常用颜色列表
    final colors = [
      '#FF0000', '#FF9800', '#FFEB3B', '#4CAF50', '#2196F3', '#9C27B0', '#673AB7',
      '#00BCD4', '#009688', '#FFC107', '#795548', '#9E9E9E', '#607D8B', '#F44336',
      '#E91E63', '#3F51B5', '#03A9F4', '#00BCD4', '#8BC34A', '#CDDC39', '#FFEB3B',
    ];
    
    return SizedBox(
      height: 60,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: colors.length,
        itemBuilder: (context, index) {
          final color = colors[index];
          final isSelected = _searchController.selectedColor.value == color;
          
          return GestureDetector(
            onTap: () {
              _searchController.setColor(color);
            },
            child: Container(
              width: 50,
              height: 50,
              margin: const EdgeInsets.only(right: 10),
              decoration: BoxDecoration(
                color: Color(int.parse(color.substring(1), radix: 16) + 0xFF000000),
                borderRadius: BorderRadius.circular(25),
                border: Border.all(
                  color: isSelected ? Colors.white : Colors.transparent,
                  width: 3,
                ),
                boxShadow: isSelected
                    ? [const BoxShadow(color: Colors.purple, blurRadius: 5)]
                    : [],
              ),
            ),
          );
        },
      ),
    );
  }
  
  /// 构建相似度滑块
  Widget _buildSimilaritySlider(BuildContext context, custom.SearchController _searchController) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('相似度阈值'),
        Obx(() {
          return Slider(
            value: _searchController.similarityThreshold.value,
            min: 0.1,
            max: 1.0,
            divisions: 9,
            label: _searchController.similarityThreshold.value.toStringAsFixed(1),
            onChanged: (value) {
              _searchController.setSimilarityThreshold(value);
            },
          );
        }),
      ],
    );
  }
  
  /// 构建搜索结果
  Widget _buildSearchResults(BuildContext context, custom.SearchController _searchController) {
    return Expanded(
      child: Obx(() {
        if (_searchController.isSearching.value) {
          return const Center(child: CircularProgressIndicator());
        }
        
        if (_searchController.searchKeyword.value.isEmpty &&
            _searchController.selectedTags.isEmpty &&
            _searchController.selectedColor.value.isEmpty) {
          return const Center(child: Text('请输入搜索条件'));
        }
        
        if (_searchController.searchResults.isEmpty) {
          return const Center(child: Text('没有找到匹配的物品'));
        }
        
        return GridView.builder(
          padding: const EdgeInsets.all(16.0),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 0.75,
          ),
          itemCount: _searchController.searchResults.length,
          itemBuilder: (context, index) {
            final item = _searchController.searchResults[index];
            
            return GestureDetector(
              onTap: () {
                Get.to(() => ItemDetailView(itemId: item.id));
              },
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 物品图片
                    SizedBox(
                      height: 150,
                      child: item.imagePaths.isNotEmpty
                          ? Image.file(
                              File(item.imagePaths.first),
                              fit: BoxFit.cover,
                              width: double.infinity,
                            )
                          : Container(
                              color: Colors.grey[800],
                              child: const Center(
                                child: Icon(Icons.image, size: 48, color: Colors.grey),
                              ),
                            ),
                    ),
                    
                    // 物品信息
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '¥${item.price.toStringAsFixed(2)}',
                            style: const TextStyle(color: Colors.purple),
                          ),
                          const SizedBox(height: 4),
                          if (item.mainColors.isNotEmpty)
                            SizedBox(
                              height: 20,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: item.mainColors.length,
                                itemBuilder: (context, idx) {
                                  return Container(
                                    width: 16,
                                    height: 16,
                                    margin: const EdgeInsets.only(right: 4),
                                    decoration: BoxDecoration(
                                      color: Color(int.parse(item.mainColors[idx].substring(1), radix: 16) + 0xFF000000),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  );
                                },
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}

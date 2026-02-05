import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../controllers/item_controller.dart';
import '../services/image_service.dart';
import '../services/category_config_service.dart';
import '../models/item_model.dart';

class AddItemView extends StatefulWidget {
  const AddItemView({super.key});

  @override
  State<AddItemView> createState() => _AddItemViewState();
}

class _AddItemViewState extends State<AddItemView> {
  late ItemController _itemController;
  final ImageService _imageService = ImageService();

  final _formKey = GlobalKey<FormState>();

  // 表单字段
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _brandController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  final TextEditingController _quantityController =
      TextEditingController(text: '1');

  // 日期选择
  DateTime _purchaseDate = DateTime.now();

  // 图片列表
  List<File> _selectedImages = [];
  List<String> _mainColors = [];

  // 标签列表
  List<String> _selectedTags = [];

  // 物品种类
  String? _selectedCategory;
  Map<String, dynamic> _formValues = {};
  Map<String, TextEditingController> _controllers = {};

  @override
  void initState() {
    super.initState();
    // 获取ItemController实例
    _itemController = Get.find<ItemController>();
    print('ItemController已获取');
    // 从路由参数获取分类
    final arguments = Get.arguments;
    if (arguments != null && arguments['category'] != null) {
      _selectedCategory = arguments['category'];
      print('选择的分类: $_selectedCategory');
    }
    // 初始化表单控制器
    _initializeFormControllers();
    print('初始化完成');
  }

  @override
  void dispose() {
    // 清理文本控制器
    _nameController.dispose();
    _priceController.dispose();
    _brandController.dispose();
    _locationController.dispose();
    _notesController.dispose();
    _quantityController.dispose();

    // 清理分类特有属性控制器
    _controllers.forEach((key, controller) => controller.dispose());

    // 清空数据
    _controllers.clear();
    _selectedImages.clear();
    _mainColors.clear();
    _selectedTags.clear();
    _formValues.clear();

    super.dispose();
  }

  /// 初始化表单控制器
  void _initializeFormControllers() {
    if (_selectedCategory != null) {
      final categoryConfig =
          CategoryConfigService.getCategoryProperties(_selectedCategory!);
      final properties = categoryConfig['properties'] as Map<String, dynamic>;

      properties.forEach((key, value) {
        _controllers[key] = TextEditingController();
        _formValues[key] = '';
      });
    }
  }

  /// 拍照
  Future<void> _takePhoto() async {
    try {
      final image = await _imageService.takePhoto();
      if (image != null) {
        setState(() {
          _selectedImages.add(image);
        });
        // 提取主色调
        await _extractMainColors(image);
      }
    } catch (e) {
      Get.snackbar('错误', '拍照失败: $e');
    }
  }

  /// 从相册选择图片
  Future<void> _pickImageFromGallery() async {
    try {
      final image = await _imageService.pickImageFromGallery();
      if (image != null) {
        setState(() {
          _selectedImages.add(image);
        });
        // 提取主色调
        await _extractMainColors(image);
      }
    } catch (e) {
      Get.snackbar('错误', '选择图片失败: $e');
    }
  }

  /// 提取图片主色调
  Future<void> _extractMainColors(File image) async {
    try {
      final colors = await _imageService.extractMainColors(image);
      setState(() {
        _mainColors.addAll(colors);
        // 去重并保留最多3个主色调
        _mainColors = _mainColors.toSet().take(3).toList();
      });
    } catch (e) {
      Get.snackbar('错误', '提取主色调失败: $e');
    }
  }

  /// 保存物品
  Future<void> _saveItem() async {
    // 强制触发表单验证
    print('开始保存物品...');

    if (_formKey.currentState?.validate() ?? false) {
      print('表单验证通过');
      try {
        // 确保分类有值
        if (_selectedCategory == null) {
          print('分类为空');
          Get.snackbar('错误', '请选择物品种类');
          return;
        }

        // 收集表单值
        Map<String, dynamic> specialProperties = {};
        _controllers.forEach((key, controller) {
          specialProperties[key] = controller.text;
        });
        print('收集到的特有属性: $specialProperties');

        // 检查必填字段
        print('名称: ${_nameController.text}');
        print('价格: ${_priceController.text}');
        print('存放位置: ${_locationController.text}');
        print('数量: ${_quantityController.text}');

        // 尝试解析数字字段
        double price = 0;
        int quantity = 0;
        try {
          price = double.parse(_priceController.text);
          quantity = int.parse(_quantityController.text);
          print('数字字段解析成功');
        } catch (e) {
          print('数字字段解析失败: $e');
          Get.snackbar('错误', '数字字段格式不正确: $e');
          return;
        }

        final item = ItemModel(
          name: _nameController.text,
          category: _selectedCategory!,
          purchaseDate: _purchaseDate,
          price: price,
          brand: _brandController.text,
          imagePaths: _selectedImages.map((file) => file.path).toList(),
          tags: _selectedTags,
          location: _locationController.text,
          notes: _notesController.text,
          mainColors: _mainColors,
          description: '',
          quantity: quantity,
          specialProperties: specialProperties,
        );

        print('准备添加物品: ${item.name}');
        await _itemController.addItem(item);
        print('物品添加成功');
        Get.snackbar('成功', '物品添加成功');
        Get.back();
      } catch (e) {
        print('保存物品失败: $e');
        Get.snackbar('错误', '保存物品失败: $e');
      }
    } else {
      print('表单验证失败');
      Get.snackbar('错误', '请检查表单填写是否正确');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('添加${_selectedCategory ?? ''}'),
        actions: [
          TextButton(
            onPressed: _saveItem,
            child: const Text('保存', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 图片选择区域
              _buildImageSelection(),

              // 主色调显示
              if (_mainColors.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12.0),
                  child: _buildMainColorsDisplay(),
                ),

              // 物品名称
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: '物品名称',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return '请输入物品名称';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),

              // 物品种类（显示已选择的分类）
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[800],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Text('物品种类: ', style: TextStyle(color: Colors.grey)),
                    Text(_selectedCategory ?? '未选择',
                        style: const TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              const SizedBox(height: 16.0),

              // 购买日期
              ListTile(
                title: const Text('购买日期'),
                subtitle: Text(DateFormat('yyyy-MM-dd').format(_purchaseDate)),
                trailing: const Icon(Icons.calendar_today),
                onTap: () async {
                  final date = await showDatePicker(
                    context: context,
                    initialDate: _purchaseDate,
                    firstDate: DateTime(2000),
                    lastDate: DateTime.now(),
                  );
                  if (date != null) {
                    setState(() {
                      _purchaseDate = date;
                    });
                  }
                },
              ),
              const SizedBox(height: 16.0),

              // 价格
              TextFormField(
                controller: _priceController,
                decoration: const InputDecoration(
                  labelText: '购买价格',
                  border: OutlineInputBorder(),
                  prefixText: '¥',
                ),
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return '请输入购买价格';
                  }
                  final price = double.tryParse(value);
                  if (price == null || price < 0) {
                    return '请输入有效的价格';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),

              // 品牌
              TextFormField(
                controller: _brandController,
                decoration: const InputDecoration(
                  labelText: '品牌',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16.0),

              // 存放位置
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(
                  labelText: '存放位置',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return '请输入存放位置';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),

              // 数量
              TextFormField(
                controller: _quantityController,
                decoration: const InputDecoration(
                  labelText: '数量',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return '请输入数量';
                  }
                  final quantity = int.tryParse(value);
                  if (quantity == null || quantity < 1) {
                    return '请输入有效的数量';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),

              // 分类特有属性
              if (_selectedCategory != null) _buildCategorySpecificProperties(),

              // 备注
              TextFormField(
                controller: _notesController,
                decoration: const InputDecoration(
                  labelText: '备注',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 32.0),
            ],
          ),
        ),
      ),
    );
  }

  /// 构建分类特有属性表单
  Widget _buildCategorySpecificProperties() {
    if (_selectedCategory == null) return Container();

    final categoryConfig =
        CategoryConfigService.getCategoryProperties(_selectedCategory!);
    final properties = categoryConfig['properties'] as Map<String, dynamic>;
    final managementFocus = categoryConfig['managementFocus'] as List<String>;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 管理重点提示
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.purple.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.purple),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('管理重点:',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.purple)),
              const SizedBox(height: 4),
              Text(managementFocus.join('、'),
                  style: const TextStyle(color: Colors.purple)),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // 特有属性表单
        Text('${_selectedCategory}特有属性',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),

        ...properties.entries.map((entry) {
          final key = entry.key;
          final config = entry.value as Map<String, dynamic>;
          final label = config['label'] as String;
          final type = config['type'] as String;
          final required = config['required'] as bool;

          return _buildFormField(key, label, type, required, config);
        }).toList(),

        const SizedBox(height: 20),
      ],
    );
  }

  /// 构建表单字段
  Widget _buildFormField(String key, String label, String type, bool required,
      Map<String, dynamic> config) {
    if (!_controllers.containsKey(key)) {
      _controllers[key] = TextEditingController();
    }

    switch (type) {
      case 'text':
      case 'textarea':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              controller: _controllers[key],
              decoration: InputDecoration(
                labelText: required ? '$label *' : label,
                border: const OutlineInputBorder(),
              ),
              maxLines: type == 'textarea' ? 3 : 1,
              validator: required
                  ? (value) {
                      if (value == null || value.isEmpty) {
                        return '请输入$label';
                      }
                      return null;
                    }
                  : null,
            ),
            const SizedBox(height: 16),
          ],
        );
      case 'number':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              controller: _controllers[key],
              decoration: InputDecoration(
                labelText: required ? '$label *' : label,
                border: const OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              validator: required
                  ? (value) {
                      if (value == null || value.isEmpty) {
                        return '请输入$label';
                      }
                      return null;
                    }
                  : null,
            ),
            const SizedBox(height: 16),
          ],
        );
      case 'date':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(required ? '$label *' : label),
            const SizedBox(height: 4),
            ListTile(
              title: Text(_formValues.containsKey(key) && _formValues[key] != ''
                  ? _formValues[key]
                  : '请选择日期'),
              trailing: const Icon(Icons.calendar_today),
              onTap: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );
                if (date != null) {
                  setState(() {
                    _formValues[key] = DateFormat('yyyy-MM-dd').format(date);
                    _controllers[key]?.text = _formValues[key];
                  });
                }
              },
            ),
            const SizedBox(height: 16),
          ],
        );
      case 'dropdown':
        final options = config['options'] as List<String>;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DropdownButtonFormField<String>(
              value: _formValues.containsKey(key) && _formValues[key] != ''
                  ? _formValues[key]
                  : null,
              decoration: InputDecoration(
                labelText: required ? '$label *' : label,
                border: const OutlineInputBorder(),
              ),
              items: options.map((option) {
                return DropdownMenuItem(
                  value: option,
                  child: Text(option),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _formValues[key] = value ?? '';
                  _controllers[key]?.text = value ?? '';
                });
              },
              validator: required
                  ? (value) {
                      if (value == null || value.isEmpty) {
                        return '请选择$label';
                      }
                      return null;
                    }
                  : null,
            ),
            const SizedBox(height: 16),
          ],
        );
      case 'bool':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Checkbox(
                  value:
                      _formValues.containsKey(key) && _formValues[key] == true,
                  onChanged: (value) {
                    setState(() {
                      _formValues[key] = value ?? false;
                      _controllers[key]?.text = value.toString();
                    });
                  },
                ),
                Text(required ? '$label *' : label),
              ],
            ),
            const SizedBox(height: 16),
          ],
        );
      default:
        return Container();
    }
  }

  /// 构建图片选择区域
  Widget _buildImageSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('物品图片',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8.0),

        // 图片列表
        SizedBox(
          height: 120,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _selectedImages.length + 1,
            itemBuilder: (context, index) {
              if (index == _selectedImages.length) {
                // 添加图片按钮
                return GestureDetector(
                  onTap: () {
                    // 显示选择菜单
                    showModalBottomSheet(
                      context: context,
                      builder: (context) {
                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ListTile(
                              leading: const Icon(Icons.camera_alt),
                              title: const Text('拍照'),
                              onTap: () {
                                Navigator.pop(context);
                                _takePhoto();
                              },
                            ),
                            ListTile(
                              leading: const Icon(Icons.photo_library),
                              title: const Text('从相册选择'),
                              onTap: () {
                                Navigator.pop(context);
                                _pickImageFromGallery();
                              },
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: Container(
                    width: 100,
                    height: 100,
                    margin: const EdgeInsets.only(right: 10),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Center(
                      child: Icon(Icons.add, size: 32, color: Colors.grey),
                    ),
                  ),
                );
              } else {
                // 已选择的图片
                return Stack(
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      margin: const EdgeInsets.only(right: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: DecorationImage(
                          image: FileImage(_selectedImages[index]),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 5,
                      right: 15,
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedImages.removeAt(index);
                          });
                        },
                        child: Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.close,
                              size: 16, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                );
              }
            },
          ),
        ),
        const SizedBox(height: 16.0),
      ],
    );
  }

  /// 构建主色调显示区域
  Widget _buildMainColorsDisplay() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('主色调',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8.0),
        SizedBox(
          height: 40,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _mainColors.length,
            itemBuilder: (context, index) {
              return Container(
                width: 40,
                height: 40,
                margin: const EdgeInsets.only(right: 10),
                decoration: BoxDecoration(
                  color: Color(
                      int.parse(_mainColors[index].substring(1), radix: 16) +
                          0xFF000000),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.white, width: 2),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

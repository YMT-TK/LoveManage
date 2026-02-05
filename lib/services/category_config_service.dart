import 'package:flutter/material.dart';

/// 物品种类配置服务
class CategoryConfigService {
  /// 获取所有物品种类
  static List<String> getAllCategories() {
    return [
      '药物类',
      '衣物类',
      '鞋子类',
      '电子产品类',
      '食品类',
      '厨具类',
      '日用品类',
      '书籍/文档类',
      '化妆品/护肤品',
      '健身器材类',
      '文具类',
      '饰品类',
      '家电类',
      '工具类',
      '绿植类',
      '其他杂物',
    ];
  }

  /// 获取物品种类对应的图标
  static IconData getCategoryIcon(String category) {
    switch (category) {
      case '药物类':
        return Icons.medical_services_outlined;
      case '衣物类':
        return Icons.checkroom_outlined;
      case '鞋子类':
        return Icons.shopping_bag_outlined;
      case '电子产品类':
        return Icons.devices_outlined;
      case '食品类':
        return Icons.food_bank_outlined;
      case '厨具类':
        return Icons.kitchen_outlined;
      case '日用品类':
        return Icons.shopping_basket_outlined;
      case '书籍/文档类':
        return Icons.book_outlined;
      case '化妆品/护肤品':
        return Icons.spa_outlined;
      case '健身器材类':
        return Icons.fitness_center_outlined;
      case '文具类':
        return Icons.edit_outlined;
      case '饰品类':
        return Icons.watch_outlined;
      case '家电类':
        return Icons.tv_outlined;
      case '工具类':
        return Icons.build_outlined;
      case '绿植类':
        return Icons.local_florist_outlined;
      case '其他杂物':
        return Icons.category_outlined;
      default:
        return Icons.category_outlined;
    }
  }

  /// 获取物品种类的特有属性配置
  static Map<String, dynamic> getCategoryProperties(String category) {
    switch (category) {
      case '药物类':
        return {
          'properties': {
            'productionDate': {
              'label': '生产日期',
              'type': 'date',
              'required': true,
            },
            'expiryDate': {
              'label': '有效期至',
              'type': 'date',
              'required': true,
            },
            'manufacturer': {
              'label': '生产厂家',
              'type': 'text',
              'required': true,
            },
            'usageMethod': {
              'label': '服用方式',
              'type': 'dropdown',
              'required': true,
              'options': ['口服', '外用'],
            },
            'indications': {
              'label': '适应症',
              'type': 'text',
              'required': false,
            },
            'dosage': {
              'label': '剂量规格',
              'type': 'text',
              'required': true,
            },
            'needRefrigeration': {
              'label': '是否需要冷藏',
              'type': 'bool',
              'required': true,
            },
            'remainingQuantity': {
              'label': '剩余数量',
              'type': 'number',
              'required': true,
            },
          },
          'managementFocus': ['有效期', '剩余数量', '存放温度'],
        };
      case '衣物类':
        return {
          'properties': {
            'season': {
              'label': '季节',
              'type': 'dropdown',
              'required': true,
              'options': ['春', '夏', '秋', '冬', '四季'],
            },
            'size': {
              'label': '尺码',
              'type': 'text',
              'required': true,
            },
            'material': {
              'label': '材质',
              'type': 'dropdown',
              'required': true,
              'options': ['棉', '麻', '化纤', '丝', '羊毛', '混纺'],
            },
            'color': {
              'label': '颜色',
              'type': 'text',
              'required': true,
            },
            'washingMethod': {
              'label': '洗涤方式',
              'type': 'text',
              'required': true,
            },
            'wearingFrequency': {
              'label': '穿着频率',
              'type': 'dropdown',
              'required': false,
              'options': ['经常', '偶尔', '很少'],
            },
          },
          'managementFocus': ['尺码', '洗涤方式', '季节适配'],
        };
      case '鞋子类':
        return {
          'properties': {
            'size': {
              'label': '尺码',
              'type': 'text',
              'required': true,
            },
            'shoeSize': {
              'label': '鞋码',
              'type': 'text',
              'required': true,
            },
            'material': {
              'label': '材质',
              'type': 'text',
              'required': true,
            },
            'color': {
              'label': '颜色',
              'type': 'text',
              'required': true,
            },
            'soleType': {
              'label': '鞋底类型',
              'type': 'text',
              'required': false,
            },
            'wearingScene': {
              'label': '穿着场景',
              'type': 'text',
              'required': false,
            },
            'isWaterproof': {
              'label': '是否防水',
              'type': 'bool',
              'required': false,
            },
            'maintenanceCycle': {
              'label': '保养周期',
              'type': 'text',
              'required': false,
            },
          },
          'managementFocus': ['鞋码', '保养周期', '穿着场景'],
        };
      case '电子产品类':
        return {
          'properties': {
            'model': {
              'label': '型号',
              'type': 'text',
              'required': true,
            },
            'serialNumber': {
              'label': '序列号',
              'type': 'text',
              'required': false,
            },
            'warrantyPeriod': {
              'label': '保修期限',
              'type': 'date',
              'required': true,
            },
            'chargingPort': {
              'label': '充电接口类型',
              'type': 'text',
              'required': false,
            },
            'batteryHealth': {
              'label': '电池健康度',
              'type': 'number',
              'required': false,
            },
            'systemVersion': {
              'label': '系统版本',
              'type': 'text',
              'required': false,
            },
            'accessories': {
              'label': '配件清单',
              'type': 'text',
              'required': false,
            },
            'repairRecords': {
              'label': '维修记录',
              'type': 'text',
              'required': false,
            },
          },
          'managementFocus': ['保修期限', '维修记录', '电池状态'],
        };
      case '食品类':
        return {
          'properties': {
            'productionDate': {
              'label': '生产日期',
              'type': 'date',
              'required': true,
            },
            'shelfLife': {
              'label': '保质期',
              'type': 'text',
              'required': true,
            },
            'storageCondition': {
              'label': '储存条件',
              'type': 'dropdown',
              'required': true,
              'options': ['常温', '冷藏', '冷冻'],
            },
            'ingredients': {
              'label': '配料表',
              'type': 'text',
              'required': false,
            },
            'isOpened': {
              'label': '是否开封',
              'type': 'bool',
              'required': true,
            },
            'openedShelfLife': {
              'label': '开封后保质期',
              'type': 'text',
              'required': false,
            },
            'eatingMethod': {
              'label': '食用方式',
              'type': 'text',
              'required': false,
            },
          },
          'managementFocus': ['保质期', '储存条件', '是否开封'],
        };
      case '厨具类':
        return {
          'properties': {
            'material': {
              'label': '材质',
              'type': 'dropdown',
              'required': true,
              'options': ['不锈钢', '陶瓷', '不粘锅', '玻璃', '铸铁', '木质'],
            },
            'useScene': {
              'label': '使用场景',
              'type': 'text',
              'required': false,
            },
            'canMicrowave': {
              'label': '是否可微波',
              'type': 'bool',
              'required': false,
            },
            'canDishwasher': {
              'label': '是否可洗碗机',
              'type': 'bool',
              'required': false,
            },
            'maintenanceMethod': {
              'label': '保养方式',
              'type': 'text',
              'required': true,
            },
            'damageStatus': {
              'label': '损坏状态',
              'type': 'text',
              'required': false,
            },
          },
          'managementFocus': ['材质适配', '保养方式'],
        };
      case '日用品类':
        return {
          'properties': {
            'specification': {
              'label': '规格',
              'type': 'text',
              'required': true,
            },
            'usageCycle': {
              'label': '使用周期',
              'type': 'text',
              'required': false,
            },
            'hasReplaceableCore': {
              'label': '是否可替换芯',
              'type': 'bool',
              'required': false,
            },
            'openDate': {
              'label': '开封日期',
              'type': 'date',
              'required': false,
            },
            'remainingAmount': {
              'label': '剩余用量',
              'type': 'text',
              'required': false,
            },
          },
          'managementFocus': ['剩余用量', '使用周期'],
        };
      case '书籍/文档类':
        return {
          'properties': {
            'author': {
              'label': '作者/发行方',
              'type': 'text',
              'required': true,
            },
            'isbn': {
              'label': 'ISBN/编号',
              'type': 'text',
              'required': false,
            },
            'version': {
              'label': '版本',
              'type': 'text',
              'required': false,
            },
            'pageCount': {
              'label': '页数/份数',
              'type': 'number',
              'required': false,
            },
            'isBorrowed': {
              'label': '是否借阅',
              'type': 'bool',
              'required': true,
            },
            'borrower': {
              'label': '借阅人',
              'type': 'text',
              'required': false,
            },
            'returnDate': {
              'label': '归还日期',
              'type': 'date',
              'required': false,
            },
            'importance': {
              'label': '重要程度',
              'type': 'dropdown',
              'required': true,
              'options': ['高', '中', '低'],
            },
          },
          'managementFocus': ['借阅状态', '重要程度'],
        };
      case '化妆品/护肤品':
        return {
          'properties': {
            'specification': {
              'label': '规格（容量）',
              'type': 'text',
              'required': true,
            },
            'productionDate': {
              'label': '生产日期',
              'type': 'date',
              'required': true,
            },
            'shelfLife': {
              'label': '保质期',
              'type': 'text',
              'required': true,
            },
            'openedShelfLife': {
              'label': '开封后保质期',
              'type': 'text',
              'required': true,
            },
            'skinType': {
              'label': '肤质适配',
              'type': 'dropdown',
              'required': true,
              'options': ['干', '油', '敏感肌', '混合'],
            },
            'ingredients': {
              'label': '成分',
              'type': 'text',
              'required': false,
            },
            'usePart': {
              'label': '使用部位',
              'type': 'text',
              'required': true,
            },
          },
          'managementFocus': ['保质期', '开封状态', '肤质适配'],
        };
      case '健身器材类':
        return {
          'properties': {
            'model': {
              'label': '型号',
              'type': 'text',
              'required': true,
            },
            'size': {
              'label': '尺寸/重量',
              'type': 'text',
              'required': false,
            },
            'fitnessUsageMethod': {
              'label': '使用方法',
              'type': 'text',
              'required': false,
            },
            'maintenanceCycle': {
              'label': '保养周期',
              'type': 'text',
              'required': true,
            },
            'damageStatus': {
              'label': '损坏状态',
              'type': 'text',
              'required': false,
            },
            'accessories': {
              'label': '配件清单',
              'type': 'text',
              'required': false,
            },
          },
          'managementFocus': ['保养周期', '损坏状态'],
        };
      case '文具类':
        return {
          'properties': {
            'specification': {
              'label': '规格（型号/尺寸）',
              'type': 'text',
              'required': true,
            },
            'color': {
              'label': '颜色',
              'type': 'text',
              'required': false,
            },
            'purpose': {
              'label': '用途',
              'type': 'text',
              'required': false,
            },
            'remainingAmount': {
              'label': '剩余用量',
              'type': 'text',
              'required': false,
            },
            'hasReplaceableCore': {
              'label': '是否可替换芯/补充装',
              'type': 'bool',
              'required': false,
            },
          },
          'managementFocus': ['剩余用量', '补充装适配'],
        };
      case '饰品类':
        return {
          'properties': {
            'material': {
              'label': '材质',
              'type': 'dropdown',
              'required': true,
              'options': ['金', '银', '合金', '织物', '宝石', '珍珠'],
            },
            'size': {
              'label': '尺寸（圈口/长度）',
              'type': 'text',
              'required': false,
            },
            'isFragile': {
              'label': '是否易碎',
              'type': 'bool',
              'required': true,
            },
            'maintenanceMethod': {
              'label': '保养方式',
              'type': 'text',
              'required': true,
            },
            'jewelryWearingFrequency': {
              'label': '佩戴频率',
              'type': 'dropdown',
              'required': false,
              'options': ['经常', '偶尔', '很少'],
            },
          },
          'managementFocus': ['材质保养', '是否易碎'],
        };
      case '家电类':
        return {
          'properties': {
            'model': {
              'label': '型号',
              'type': 'text',
              'required': true,
            },
            'power': {
              'label': '功率',
              'type': 'text',
              'required': false,
            },
            'capacity': {
              'label': '容量',
              'type': 'text',
              'required': false,
            },
            'warrantyPeriod': {
              'label': '保修期限',
              'type': 'date',
              'required': true,
            },
            'installationDate': {
              'label': '安装日期',
              'type': 'date',
              'required': false,
            },
            'repairRecords': {
              'label': '维修记录',
              'type': 'text',
              'required': false,
            },
            'usageYears': {
              'label': '使用年限',
              'type': 'number',
              'required': false,
            },
            'energyRating': {
              'label': '能耗等级',
              'type': 'text',
              'required': false,
            },
          },
          'managementFocus': ['保修期限', '维修记录', '能耗'],
        };
      case '工具类':
        return {
          'properties': {
            'model': {
              'label': '型号',
              'type': 'text',
              'required': false,
            },
            'purpose': {
              'label': '用途',
              'type': 'text',
              'required': true,
            },
            'material': {
              'label': '材质',
              'type': 'text',
              'required': false,
            },
            'isInsulated': {
              'label': '是否绝缘',
              'type': 'bool',
              'required': false,
            },
            'damageStatus': {
              'label': '损坏状态',
              'type': 'text',
              'required': false,
            },
            'maintenanceCycle': {
              'label': '保养周期',
              'type': 'text',
              'required': false,
            },
            'accessories': {
              'label': '配件清单',
              'type': 'text',
              'required': false,
            },
          },
          'managementFocus': ['损坏状态', '使用安全'],
        };
      case '绿植类':
        return {
          'properties': {
            'variety': {
              'label': '品种',
              'type': 'text',
              'required': true,
            },
            'growthHabit': {
              'label': '生长习性',
              'type': 'dropdown',
              'required': true,
              'options': ['喜阳', '喜阴', '半阴半阳'],
            },
            'wateringCycle': {
              'label': '浇水周期',
              'type': 'text',
              'required': true,
            },
            'fertilizingCycle': {
              'label': '施肥周期',
              'type': 'text',
              'required': false,
            },
            'isToxic': {
              'label': '是否有毒',
              'type': 'bool',
              'required': false,
            },
            'pruningRecords': {
              'label': '修剪记录',
              'type': 'text',
              'required': false,
            },
            'survivalStatus': {
              'label': '存活状态',
              'type': 'text',
              'required': true,
            },
          },
          'managementFocus': ['浇水/施肥周期', '存活状态'],
        };
      case '其他杂物':
        return {
          'properties': {
            'customProperties': {
              'label': '自定义属性',
              'type': 'text',
              'required': false,
            },
          },
          'managementFocus': ['灵活扩展'],
        };
      default:
        return {
          'properties': {},
          'managementFocus': [],
        };
    }
  }

  /// 获取公共属性配置
  static Map<String, dynamic> getCommonProperties() {
    return {
      'name': {
        'label': '名称',
        'type': 'text',
        'required': true,
      },
      'category': {
        'label': '类别',
        'type': 'text',
        'required': true,
      },
      'purchaseDate': {
        'label': '购买日期',
        'type': 'date',
        'required': true,
      },
      'price': {
        'label': '购买价格',
        'type': 'number',
        'required': true,
      },
      'location': {
        'label': '存放位置',
        'type': 'text',
        'required': true,
      },
      'quantity': {
        'label': '数量',
        'type': 'number',
        'required': true,
      },
      'notes': {
        'label': '备注',
        'type': 'textarea',
        'required': false,
      },
    };
  }
}

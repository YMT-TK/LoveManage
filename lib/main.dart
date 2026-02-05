import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'services/hive_service.dart';
import 'controllers/item_controller.dart';
import 'views/home_view.dart';
import 'views/add_item_view.dart';
import 'views/search_view.dart';
import 'views/item_detail_view.dart';
import 'views/tag_management_view.dart';

var logger = Logger();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // 初始化Hive数据库
  final hiveService = HiveService();
  await hiveService.initHive();
  
  // 初始化ItemController
  Get.put(ItemController());
  logger.i('ItemController initialized');
  
  logger.i('App initialized');
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: '物品管理',
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.purple,
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.purple,
        useMaterial3: true,
      ),
      themeMode: ThemeMode.dark,
      home: const HomeView(),
      debugShowCheckedModeBanner: false,
      getPages: [
        GetPage(name: '/', page: () => const HomeView()),
        GetPage(name: '/add-item', page: () => const AddItemView()),
        GetPage(name: '/search', page: () => const SearchView()),
        GetPage(name: '/item/:id', page: () => ItemDetailView(itemId: Get.parameters['id']!)),
        GetPage(name: '/tags', page: () => TagManagementView()),
      ],
    );
  }
}

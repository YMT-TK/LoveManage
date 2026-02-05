import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/item_model.dart';
import '../models/tag_model.dart';
import '../models/migration_record_model.dart';
import '../models/borrow_record_model.dart';
import '../models/backup_record_model.dart';

class HiveService {
  /// 初始化Hive数据库
  Future<void> initHive() async {
    // 配置Hive
    await Hive.initFlutter();
    
    // 注册所有适配器
    Hive.registerAdapter(ItemModelAdapter());
    Hive.registerAdapter(TagModelAdapter());
    Hive.registerAdapter(MigrationRecordAdapter());
    Hive.registerAdapter(BorrowRecordAdapter());
    Hive.registerAdapter(BackupRecordAdapter());
    
    // 打开所有箱
    await Hive.openBox<ItemModel>('items');
    await Hive.openBox<TagModel>('tags');
    await Hive.openBox<MigrationRecord>('migrationRecords');
    await Hive.openBox<BorrowRecord>('borrowRecords');
    await Hive.openBox<BackupRecord>('backupRecords');
    await Hive.openBox('settings');
  }
  
  /// 获取物品箱
  Box<ItemModel> get itemsBox => Hive.box<ItemModel>('items');
  
  /// 获取标签箱
  Box<TagModel> get tagsBox => Hive.box<TagModel>('tags');
  
  /// 获取迁移记录箱
  Box<MigrationRecord> get migrationRecordsBox => Hive.box<MigrationRecord>('migrationRecords');
  
  /// 获取借用记录箱
  Box<BorrowRecord> get borrowRecordsBox => Hive.box<BorrowRecord>('borrowRecords');
  
  /// 获取备份记录箱
  Box<BackupRecord> get backupRecordsBox => Hive.box<BackupRecord>('backupRecords');
  
  /// 获取设置箱
  Box get settingsBox => Hive.box('settings');
  
  /// 关闭所有Hive箱
  Future<void> closeHive() async {
    await Hive.close();
  }
}

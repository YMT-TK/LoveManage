import 'package:hive/hive.dart';

part 'backup_record_model.g.dart';

@HiveType(typeId: 4)
class BackupRecord {
  @HiveField(0)
  String id;
  
  @HiveField(1)
  String backupPath;
  
  @HiveField(2)
  DateTime backupDate;
  
  @HiveField(3)
  int fileSize;
  
  @HiveField(4)
  bool isEncrypted;
  
  @HiveField(5)
  String? notes;
  
  BackupRecord({
    required this.id,
    required this.backupPath,
    required this.backupDate,
    required this.fileSize,
    this.isEncrypted = false,
    this.notes,
  });
}

import 'package:hive/hive.dart';

part 'migration_record_model.g.dart';

@HiveType(typeId: 2)
class MigrationRecord {
  @HiveField(0)
  String id;
  
  @HiveField(1)
  String itemId;
  
  @HiveField(2)
  String oldLocation;
  
  @HiveField(3)
  String newLocation;
  
  @HiveField(4)
  DateTime migrationDate;
  
  @HiveField(5)
  String? notes;
  
  MigrationRecord({
    required this.id,
    required this.itemId,
    required this.oldLocation,
    required this.newLocation,
    required this.migrationDate,
    this.notes,
  });
}

import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'item_model.g.dart';

@HiveType(typeId: 0)
class ItemModel {
  @HiveField(0)
  String id;
  
  @HiveField(1)
  String name;
  
  @HiveField(2)
  String category;
  
  @HiveField(3)
  DateTime purchaseDate;
  
  @HiveField(4)
  double price;
  
  @HiveField(5)
  String brand;
  
  @HiveField(6)
  List<String> imagePaths;
  
  @HiveField(7)
  List<String> tags;
  
  @HiveField(8)
  String location;
  
  @HiveField(9)
  DateTime? expiryDate;
  
  @HiveField(10)
  String? expiryType;
  
  @HiveField(11)
  String? notes;
  
  @HiveField(12)
  String? voiceNotePath;
  
  @HiveField(13)
  bool isDeleted;
  
  @HiveField(14)
  DateTime createdAt;
  
  @HiveField(15)
  DateTime updatedAt;
  
  @HiveField(16)
  List<String> mainColors;
  
  @HiveField(17)
  String description;
  
  @HiveField(18)
  int quantity;
  
  @HiveField(19)
  Map<String, dynamic> specialProperties;
  
  ItemModel({
    String? id,
    required this.name,
    required this.category,
    required this.purchaseDate,
    required this.price,
    required this.brand,
    required this.imagePaths,
    required this.tags,
    required this.location,
    this.expiryDate,
    this.expiryType,
    this.notes,
    this.voiceNotePath,
    this.isDeleted = false,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.mainColors = const [],
    this.description = '',
    int? quantity,
    Map<String, dynamic>? specialProperties,
  })  : id = id ?? Uuid().v4(),
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now(),
        quantity = quantity ?? 1,
        specialProperties = specialProperties ?? {};
}

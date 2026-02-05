import 'package:hive/hive.dart';

part 'borrow_record_model.g.dart';

@HiveType(typeId: 3)
class BorrowRecord {
  @HiveField(0)
  String id;
  
  @HiveField(1)
  String itemId;
  
  @HiveField(2)
  String borrower;
  
  @HiveField(3)
  DateTime borrowDate;
  
  @HiveField(4)
  DateTime? returnDate;
  
  @HiveField(5)
  String? notes;
  
  @HiveField(6)
  bool isReturned;
  
  BorrowRecord({
    required this.id,
    required this.itemId,
    required this.borrower,
    required this.borrowDate,
    this.returnDate,
    this.notes,
    this.isReturned = false,
  });
}

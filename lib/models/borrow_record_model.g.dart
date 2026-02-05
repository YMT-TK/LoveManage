// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'borrow_record_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class BorrowRecordAdapter extends TypeAdapter<BorrowRecord> {
  @override
  final int typeId = 3;

  @override
  BorrowRecord read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return BorrowRecord(
      id: fields[0] as String,
      itemId: fields[1] as String,
      borrower: fields[2] as String,
      borrowDate: fields[3] as DateTime,
      returnDate: fields[4] as DateTime?,
      notes: fields[5] as String?,
      isReturned: fields[6] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, BorrowRecord obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.itemId)
      ..writeByte(2)
      ..write(obj.borrower)
      ..writeByte(3)
      ..write(obj.borrowDate)
      ..writeByte(4)
      ..write(obj.returnDate)
      ..writeByte(5)
      ..write(obj.notes)
      ..writeByte(6)
      ..write(obj.isReturned);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BorrowRecordAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

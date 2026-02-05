// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ItemModelAdapter extends TypeAdapter<ItemModel> {
  @override
  final int typeId = 0;

  @override
  ItemModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ItemModel(
      id: fields[0] as String?,
      name: fields[1] as String,
      category: fields[2] as String,
      purchaseDate: fields[3] as DateTime,
      price: fields[4] as double,
      brand: fields[5] as String,
      imagePaths: (fields[6] as List).cast<String>(),
      tags: (fields[7] as List).cast<String>(),
      location: fields[8] as String,
      expiryDate: fields[9] as DateTime?,
      expiryType: fields[10] as String?,
      notes: fields[11] as String?,
      voiceNotePath: fields[12] as String?,
      isDeleted: fields[13] as bool,
      createdAt: fields[14] as DateTime?,
      updatedAt: fields[15] as DateTime?,
      mainColors: (fields[16] as List).cast<String>(),
      description: fields[17] as String,
      quantity: fields[18] as int? ?? 1,
      specialProperties: (fields[19] as Map?)?.cast<String, dynamic>() ?? {},
    );
  }

  @override
  void write(BinaryWriter writer, ItemModel obj) {
    writer
      ..writeByte(20)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.category)
      ..writeByte(3)
      ..write(obj.purchaseDate)
      ..writeByte(4)
      ..write(obj.price)
      ..writeByte(5)
      ..write(obj.brand)
      ..writeByte(6)
      ..write(obj.imagePaths)
      ..writeByte(7)
      ..write(obj.tags)
      ..writeByte(8)
      ..write(obj.location)
      ..writeByte(9)
      ..write(obj.expiryDate)
      ..writeByte(10)
      ..write(obj.expiryType)
      ..writeByte(11)
      ..write(obj.notes)
      ..writeByte(12)
      ..write(obj.voiceNotePath)
      ..writeByte(13)
      ..write(obj.isDeleted)
      ..writeByte(14)
      ..write(obj.createdAt)
      ..writeByte(15)
      ..write(obj.updatedAt)
      ..writeByte(16)
      ..write(obj.mainColors)
      ..writeByte(17)
      ..write(obj.description)
      ..writeByte(18)
      ..write(obj.quantity)
      ..writeByte(19)
      ..write(obj.specialProperties);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ItemModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'backup_record_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class BackupRecordAdapter extends TypeAdapter<BackupRecord> {
  @override
  final int typeId = 4;

  @override
  BackupRecord read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return BackupRecord(
      id: fields[0] as String,
      backupPath: fields[1] as String,
      backupDate: fields[2] as DateTime,
      fileSize: fields[3] as int,
      isEncrypted: fields[4] as bool,
      notes: fields[5] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, BackupRecord obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.backupPath)
      ..writeByte(2)
      ..write(obj.backupDate)
      ..writeByte(3)
      ..write(obj.fileSize)
      ..writeByte(4)
      ..write(obj.isEncrypted)
      ..writeByte(5)
      ..write(obj.notes);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BackupRecordAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

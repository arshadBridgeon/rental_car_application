// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'carmodel.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CarmodelAdapter extends TypeAdapter<Carmodel> {
  @override
  final int typeId = 1;

  @override
  Carmodel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Carmodel(
      brand: fields[1] as String,
      imagepath: fields[2] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Carmodel obj) {
    writer
      ..writeByte(2)
      ..writeByte(1)
      ..write(obj.brand)
      ..writeByte(2)
      ..write(obj.imagepath);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CarmodelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

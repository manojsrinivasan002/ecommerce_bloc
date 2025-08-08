// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CategoryAdapter extends TypeAdapter<Category> {
  @override
  final int typeId = 1;

  @override
  Category read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return Category.men;
      case 1:
        return Category.women;
      case 2:
        return Category.jewelery;
      case 3:
        return Category.electronics;
      default:
        return Category.men;
    }
  }

  @override
  void write(BinaryWriter writer, Category obj) {
    switch (obj) {
      case Category.men:
        writer.writeByte(0);
        break;
      case Category.women:
        writer.writeByte(1);
        break;
      case Category.jewelery:
        writer.writeByte(2);
        break;
      case Category.electronics:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CategoryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

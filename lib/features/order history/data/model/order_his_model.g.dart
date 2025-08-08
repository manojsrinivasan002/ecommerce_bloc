// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_his_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class OrderHisModelAdapter extends TypeAdapter<OrderHisModel> {
  @override
  final int typeId = 4;

  @override
  OrderHisModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return OrderHisModel(
      id: fields[0] as String,
      products: (fields[1] as List).cast<CartEntity>(),
      totalPrice: fields[2] as double,
      paymentMethod: fields[3] as String,
      dateTime: fields[4] as DateTime,
      icon: fields[5] as Widget,
    );
  }

  @override
  void write(BinaryWriter writer, OrderHisModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.products)
      ..writeByte(2)
      ..write(obj.totalPrice)
      ..writeByte(3)
      ..write(obj.paymentMethod)
      ..writeByte(4)
      ..write(obj.dateTime)
      ..writeByte(5)
      ..write(obj.icon);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OrderHisModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

import 'package:ecommerce_bloc/features/cart/domain/entity/cart_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:hive/hive.dart';
part 'order_his_model.g.dart';

@HiveType(typeId: 4)
class OrderHisModel extends HiveObject {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final List<CartEntity> products;
  @HiveField(2)
  final double totalPrice;
  @HiveField(3)
  final String paymentMethod;
  @HiveField(4)
  final DateTime dateTime;
  @HiveField(5)
  final Widget? icon;

  OrderHisModel({
    required this.id,
    required this.products,
    required this.totalPrice,
    required this.paymentMethod,
    required this.dateTime,
    this.icon,
  });
}

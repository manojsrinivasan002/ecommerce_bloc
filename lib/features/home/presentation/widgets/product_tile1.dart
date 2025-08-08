import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_bloc/core/utils/models/product.dart';
import 'package:ecommerce_bloc/features/cart/domain/entity/cart_entity.dart';
import 'package:flutter/material.dart';

class ProductTile1 extends StatelessWidget {
  final Product? product;
  final CartEntity? cartItem;
  const ProductTile1({super.key, this.product, this.cartItem});

  @override
  Widget build(BuildContext context) {
    final imageUrl = product?.imageUrl ?? cartItem?.imageUrl ?? '';
    final title = product?.title ?? cartItem?.title ?? '';
    final price = product?.price ?? cartItem?.price ?? 0.0;

    return Container(
      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
      margin: EdgeInsets.only(right: 10),
      width: MediaQuery.of(context).size.width * 0.90,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          CachedNetworkImage(
            imageUrl: imageUrl,
            height: 100,
            width: 80,
            fit: BoxFit.contain,
          ),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                SizedBox(height: 5),
                Row(
                  children: [
                    Text(cartItem?.rating.rate.toString() ?? '0.0'),
                    SizedBox(width: 5),
                    Icon(Icons.star_rate_rounded, size: 20),
                  ],
                ),
                SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Qty: ${cartItem?.quantity ?? 1}"),
                    Text(
                      "₹${(cartItem?.price ?? 0.0) * (cartItem?.quantity ?? 1)}",
                      style: TextStyle(fontSize: 15),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

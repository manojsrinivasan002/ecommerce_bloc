import 'dart:ui';
import 'package:ecommerce_bloc/features/home/presentation/widgets/product_btm_sht.dart';
import 'package:ecommerce_bloc/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:ecommerce_bloc/core/utils/models/product.dart';
import 'package:ecommerce_bloc/features/favourites/presentation/cubit/fav_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:lottie/lottie.dart';

class ProductTile extends StatefulWidget {
  final Product product;
  const ProductTile({super.key, required this.product});

  @override
  State<ProductTile> createState() => _ProductTileState();
}

class _ProductTileState extends State<ProductTile>
    with TickerProviderStateMixin {
  late AnimationController _cartController, _favouriteController;
  late Animation<Offset> _cartJumpAnimation, _favJumpAnimation;

  @override
  void initState() {
    super.initState();

    _cartController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _favouriteController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _cartJumpAnimation =
        Tween<Offset>(begin: Offset.zero, end: const Offset(0, -0.1)).animate(
          CurvedAnimation(parent: _cartController, curve: Curves.easeInOut),
        );

    _favJumpAnimation =
        Tween<Offset>(begin: Offset.zero, end: const Offset(0, -0.1)).animate(
          CurvedAnimation(
            parent: _favouriteController,
            curve: Curves.easeInOut,
          ),
        );

    _cartController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          _cartController.reset();
        });
      }
    });
    _favouriteController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          _favouriteController.reset();
        });
      }
    });
  }

  void showProductBtmSht() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
            ),
            child: ProductBtmSht(product: widget.product),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _cartController.dispose();
    _favouriteController.dispose();
    super.dispose();
  }

  Widget _buildActionButton({
    required Widget icon,
    required VoidCallback onPressed,
    required AnimationController controller,
    required Animation<Offset> animation,
  }) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Transform.translate(offset: animation.value * 70, child: child);
      },
      child: IconButton(
        onPressed: () {
          onPressed();
          controller.forward();
        },
        icon: icon,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    return GestureDetector(
      onTap: showProductBtmSht,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          border: Border.all(
            width: 0.5,
            color: Colors.grey.shade300,
            style: BorderStyle.solid,
          ),
          color: Colors.white,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(widget.product.rating.rate.toString()),
                    const SizedBox(width: 5),
                    const Icon(Icons.star_rate_rounded, color: Colors.black),
                  ],
                ),
                Text(
                  "₹${product.price}",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Stack(
              alignment: Alignment.bottomCenter,
              children: [
                CachedNetworkImage(
                  imageUrl: product.imageUrl,
                  fit: BoxFit.contain,
                  height: MediaQuery.of(context).size.height * 0.17,
                  width: MediaQuery.of(context).size.height * 0.17,
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(25),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(0.5),
                        border: Border.all(color: Colors.white),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildActionButton(
                            icon:
                                context.watch<CartCubit>().isItemInCart(
                                  widget.product.id,
                                )
                                ? Icon(
                                    Icons.shopping_bag,
                                    size: 20,
                                    color: Colors.black,
                                  )
                                : Icon(
                                    Icons.shopping_bag_outlined,
                                    size: 20,
                                    color: Colors.white,
                                  ),
                            onPressed: () {
                              context.read<CartCubit>().toggleItemInCart(
                                product,
                              );
                            },
                            controller: _cartController,
                            animation: _cartJumpAnimation,
                          ),
                          Expanded(
                            child: Text(
                              product.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),

                          _buildActionButton(
                            icon:
                                context.watch<FavCubit>().isItemInFav(
                                  widget.product.id,
                                )
                                ? Icon(
                                    Icons.favorite,
                                    color: Colors.black,
                                    size: 20,
                                  )
                                : Icon(
                                    Icons.favorite_outline,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                            onPressed: () {
                              context.read<FavCubit>().toggleFav(
                                widget.product,
                              );
                            },
                            controller: _favouriteController,
                            animation: _favJumpAnimation,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

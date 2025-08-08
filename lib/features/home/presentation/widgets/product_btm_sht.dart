import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_bloc/core/utils/models/product.dart';
import 'package:ecommerce_bloc/core/utils/payment_page.dart';
import 'package:ecommerce_bloc/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:ecommerce_bloc/features/favourites/presentation/cubit/fav_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive/hive.dart';

class ProductBtmSht extends StatefulWidget {
  final Product product;
  const ProductBtmSht({super.key, required this.product});

  @override
  State<ProductBtmSht> createState() => _ProductBtmShtState();
}

class _ProductBtmShtState extends State<ProductBtmSht> {
  bool _showFullDesc = false;
  bool _showLoader = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.85,
        width: double.infinity,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.height * 0.02,
            vertical: MediaQuery.of(context).size.height * 0.02,
          ),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () {
                              context.read<FavCubit>().toggleFav(
                                widget.product,
                              );
                            },
                            child: Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade200,
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.grey.shade300),
                              ),
                              child:
                                  context.watch<FavCubit>().isItemInFav(
                                    widget.product.id,
                                  )
                                  ? Icon(Icons.favorite)
                                  : Icon(Icons.favorite_outline),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              context.read<CartCubit>().toggleItemInCart(
                                widget.product,
                              );
                            },
                            child: Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade200,
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.grey.shade300),
                              ),
                              child:
                                  context.watch<CartCubit>().isItemInCart(
                                    widget.product.id,
                                  )
                                  ? Icon(Icons.shopping_bag)
                                  : Icon(Icons.shopping_bag_outlined),
                            ),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          CachedNetworkImage(
                            imageUrl: widget.product.imageUrl,
                            height: 300,
                            width: 300,
                            fit: BoxFit.contain,
                          ),
                          SizedBox(
                            height: MediaQuery.of(context).size.height * 0.03,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Column(
                                children: [
                                  colorContainer(Colors.blueGrey.shade700),
                                  SizedBox(height: 5),
                                  chooseContainer(
                                    Border.all(color: Colors.black),
                                  ),
                                ],
                              ),
                              SizedBox(width: 15),
                              Column(
                                children: [
                                  colorContainer(Colors.black),
                                  SizedBox(height: 5),
                                  chooseContainer(
                                    Border.all(color: Colors.grey.shade300),
                                  ),
                                ],
                              ),
                              SizedBox(width: 15),
                              Column(
                                children: [
                                  colorContainer(Colors.grey),
                                  SizedBox(height: 5),
                                  chooseContainer(
                                    Border.all(color: Colors.grey.shade300),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.03,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.product.title,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "₹${widget.product.price.toString()}",
                                style: TextStyle(fontSize: 18),
                              ),
                              Row(
                                children: [
                                  Text(
                                    widget.product.rating.rate.toString(),
                                    style: TextStyle(fontSize: 15),
                                  ),
                                  SizedBox(width: 10),
                                  Icon(
                                    Icons.star_rate_rounded,
                                    color: Colors.black,
                                    size: 20,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Product Info",
                                style: TextStyle(fontSize: 18),
                              ),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _showFullDesc = !_showFullDesc;
                                  });
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 15,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Colors.grey.shade300,
                                    ),
                                    color: Colors.grey.shade100,
                                    borderRadius: BorderRadius.circular(25),
                                  ),
                                  child: Row(
                                    children: [
                                      _showFullDesc
                                          ? Text(
                                              "See less",
                                              style: TextStyle(
                                                fontSize: 15,
                                                color: Colors.grey,
                                              ),
                                            )
                                          : Text(
                                              "See more",
                                              style: TextStyle(
                                                fontSize: 15,
                                                color: Colors.grey,
                                              ),
                                            ),
                                      SizedBox(width: 5),
                                      _showFullDesc
                                          ? Icon(Icons.keyboard_arrow_up)
                                          : Icon(Icons.keyboard_arrow_down),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          if (_showFullDesc)
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                border: Border.all(color: Colors.grey.shade300),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Text(
                                widget.product.desc,
                                style: TextStyle(fontSize: 15),
                              ),
                            )
                          else
                            SizedBox.shrink(),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _showLoader = true;
                  });
                  Future.delayed(Duration(seconds: 3), () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            PaymentPage(product: widget.product),
                      ),
                    );
                  });
                },
                child: Container(
                  margin: EdgeInsets.only(top: 10),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                  child: Center(
                    child: _showLoader
                        ? SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 3,
                            ),
                          )
                        : Text(
                            "Buy now",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget colorContainer(Color? color) {
    return Container(
      height: 6,
      width: 25,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }

  Widget chooseContainer(BoxBorder? border) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: border,
      ),
      child: CachedNetworkImage(
        imageUrl: widget.product.imageUrl,
        height: 80,
        width: 80,
        fit: BoxFit.contain,
      ),
    );
  }
}

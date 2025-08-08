import 'package:ecommerce_bloc/core/utils/bottom_nav_bar.dart';
import 'package:ecommerce_bloc/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:ecommerce_bloc/features/cart/presentation/cubit/cart_state.dart';
import 'package:flutter/Material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:lottie/lottie.dart';

class OrderedPage extends StatefulWidget {
  final String paymentMethod;
  final double? discount;
  final int? deliveryFee;
  const OrderedPage({
    super.key,
    required this.paymentMethod,
    this.discount,
    this.deliveryFee,
  });

  @override
  State<OrderedPage> createState() => _OrderedPageState();
}

class _OrderedPageState extends State<OrderedPage> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    final cartState = context.watch<CartCubit>().state;
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.grey.shade100,
        title: Text(
          "Payment Confirmation",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: MediaQuery.of(context).size.width * 0.02,
        ),
        child: Column(
          children: [
            Expanded(
              child: Column(
                children: [
                  Lottie.asset(
                    "lib/core/utils/assets/animations/Completed Successfully.json",
                    height: 200,
                    width: 200,
                  ),
                  Center(
                    child: Column(
                      children: [
                        Text(
                          "Payment successful",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "Total amount paid by ${widget.paymentMethod}",
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                        Text(
                          "Please help us with our product review",
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  if (cartState is CartLoadedState)
                    Flexible(child: _buildOrderSummary(cartState)),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {
                setState(() {
                  _isLoading = true;
                  Future.delayed(Duration(seconds: 3), () {
                    context.read<CartCubit>().clearCart();
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => BottomNavBar()),
                      (route) => false,
                    );
                  });
                });
              },
              child: Container(
                margin: EdgeInsets.symmetric(vertical: 5),
                padding: EdgeInsets.symmetric(vertical: 15),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(
                  child: _isLoading
                      ? SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 3,
                          ),
                        )
                      : Text(
                          "Continue shopping",
                          style: TextStyle(color: Colors.white),
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderSummary(CartLoadedState state) {
    final cartItems = state.cartItems;
    final totalPrice = context.read<CartCubit>().getCartTotal();
    final discount = widget.discount ?? 0.0;
    final deliveryFee = widget.deliveryFee ?? 0;
    final totalFinal = (totalPrice + deliveryFee) - discount;

    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.grey,
              offset: Offset(0, -1),
              blurRadius: 15,
              spreadRadius: 5,
            ),
          ],
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade300),
        ),
        margin: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                physics: BouncingScrollPhysics(),
                itemCount: cartItems.length,
                itemBuilder: (context, index) {
                  final cartItem = cartItems[index];
                  final itemTotal = cartItem.price * cartItem.quantity;
                  final isLastItem = index == cartItems.length - 1;
                  return Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    cartItem.title,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                SizedBox(width: 10),
                                Text(
                                  "Qty: (${cartItem.quantity.toString()})",
                                  style: TextStyle(fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Text(
                              "₹${itemTotal.toStringAsFixed(2)}",
                              textAlign: TextAlign.end,
                            ),
                          ),
                        ],
                      ),
                      if (!isLastItem)
                        Divider(color: Colors.grey, thickness: 0.5),
                    ],
                  );
                },
              ),
            ),
            Column(
              children: [
                Divider(color: Colors.grey, thickness: 0.5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Discount"),
                    Text("₹${discount.toStringAsFixed(2)}"),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Delivery Fee"),
                    Text("₹${deliveryFee.toStringAsFixed(2)}"),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Total Amount",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "₹${totalFinal.toStringAsFixed(2)}",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

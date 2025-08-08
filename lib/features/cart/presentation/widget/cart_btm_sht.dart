import 'package:ecommerce_bloc/core/utils/location_dialog.dart';
import 'package:ecommerce_bloc/core/utils/location_service.dart';
import 'package:ecommerce_bloc/core/utils/payment_page.dart';
import 'package:ecommerce_bloc/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:ecommerce_bloc/features/cart/presentation/cubit/cart_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hive/hive.dart';

class CartBtmSht extends StatefulWidget {
  const CartBtmSht({super.key});

  @override
  State<CartBtmSht> createState() => _CartBtmShtState();
}

class _CartBtmShtState extends State<CartBtmSht> {
  late Future<String?> _location;
  late final TextEditingController _locController;
  bool _isLoaded = false;

  @override
  void initState() {
    super.initState();
    _location = context.read<LocationService>().getLocation();
    _locController = TextEditingController();
  }

  @override
  void dispose() {
    super.dispose();
    _locController.dispose();
  }

  void saveLocation() async {
    if (_locController.text.isEmpty) {
      Fluttertoast.showToast(msg: "Provide your location");
      return;
    }
    await LocationService().saveLocation(_locController.text);
    setState(() {
      _location = LocationService().getLocation();
    });
    Navigator.pop(context);
  }

  void openLocationDlg() {
    showDialog(
      context: context,
      builder: (context) {
        return LocationDialog(
          onSave: saveLocation,
          onCancel: () => Navigator.pop(context),
          controller: _locController,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final cartState = context.watch<CartCubit>().state;
    if (cartState is CartLoadedState) {
      final cartItems = cartState.cartItems;
      final totalPrice = context.read<CartCubit>().getCartTotal();
      final discount = totalPrice * 0.10;
      final deliveryFee = 55;
      final totalFinal = (totalPrice + deliveryFee) - discount;
      return SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey.shade300),
              ),
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
              // margin: EdgeInsets.only(left: 15, right: 15, top: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Text(
                              "Deliver to: ",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 1,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(color: Colors.grey.shade300),
                              ),
                              child: Text("Home"),
                            ),
                          ],
                        ),
                      ),
                      TextButton(
                        onPressed: openLocationDlg,
                        child: Text(
                          "Edit",
                          style: TextStyle(color: Colors.black, fontSize: 15),
                        ),
                      ),
                    ],
                  ),
                  FutureBuilder<String?>(
                    future: _location,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Text(
                          "Loading...",
                          style: TextStyle(color: Colors.grey, fontSize: 15),
                        );
                      } else if (snapshot.hasError) {
                        return Text(
                          "Error",
                          style: TextStyle(color: Colors.red, fontSize: 15),
                        );
                      } else {
                        final location = snapshot.data ?? "Add your address";
                        return Padding(
                          padding: const EdgeInsets.only(left: 5),
                          child: Text(
                            location,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 15,
                              color: Colors.grey,
                            ),
                          ),
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
              margin: EdgeInsets.only(top: 15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Price Details",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Divider(color: Colors.grey),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Price (${cartItems.length} items)",
                        style: TextStyle(fontSize: 15),
                      ),
                      Text(
                        "₹${totalPrice.toStringAsFixed(2)}",
                        style: TextStyle(fontSize: 15),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Discount", style: TextStyle(fontSize: 15)),
                      Text(
                        "-₹${discount.toStringAsFixed(2)}",
                        style: TextStyle(fontSize: 15),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Delivery fee", style: TextStyle(fontSize: 15)),
                      Text(
                        "₹${deliveryFee.toStringAsFixed(2)}",
                        style: TextStyle(fontSize: 15),
                      ),
                    ],
                  ),
                  Divider(color: Colors.grey),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Total Amount",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "₹${totalFinal.toStringAsFixed(2)}",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: cartItems.isNotEmpty
                  ? () {
                      setState(() {
                        _isLoaded = true;
                      });
                      Future.delayed(Duration(seconds: 3), () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PaymentPage(
                              cartItems: cartItems,
                              discount: discount,
                              deliveryFee: deliveryFee,
                            ),
                          ),
                        );
                      });
                    }
                  : null,
              child: Container(
                margin: EdgeInsets.only(top: 15),
                padding: EdgeInsets.symmetric(vertical: 15),
                decoration: BoxDecoration(
                  color: cartItems.isNotEmpty
                      ? Colors.black
                      : Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(
                  child: _isLoaded
                      ? SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 3,
                          ),
                        )
                      : Text(
                          "Proceed to checkout",
                          style: TextStyle(color: Colors.white),
                        ),
                ),
              ),
            ),
          ],
        ),
      );
    }
    return const Center(child: Text("Cart is empty"));
  }
}

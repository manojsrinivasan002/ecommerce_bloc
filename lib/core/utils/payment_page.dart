import 'package:ecommerce_bloc/core/utils/bottom_nav_bar.dart';
import 'package:ecommerce_bloc/core/utils/location_service.dart';
import 'package:ecommerce_bloc/core/utils/models/product.dart';
import 'package:ecommerce_bloc/core/utils/ordered_page.dart';
import 'package:ecommerce_bloc/features/cart/domain/entity/cart_entity.dart';
import 'package:ecommerce_bloc/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:ecommerce_bloc/features/cart/presentation/cubit/cart_state.dart';
import 'package:ecommerce_bloc/features/home/presentation/pages/home.dart';
import 'package:ecommerce_bloc/features/home/presentation/widgets/product_tile1.dart';
import 'package:ecommerce_bloc/features/order%20history/data/model/order_his_model.dart';
import 'package:ecommerce_bloc/features/order%20history/presentation/cubit/order_his_cubit.dart';
import 'package:flutter/Material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';

class PaymentPage extends StatefulWidget {
  final Product? product;
  final List<CartEntity>? cartItems;
  final double? discount;
  final int? deliveryFee;
  const PaymentPage({
    super.key,
    this.product,
    this.cartItems,
    this.discount,
    this.deliveryFee,
  });

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage>
    with TickerProviderStateMixin {
  late Future<String?> _location;
  late final TabController _tabController;
  int _selectedCard = 0;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _location = LocationService().getLocation();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isCartFlow = widget.cartItems != null && widget.cartItems!.isNotEmpty;
    final cartState = context.read<CartCubit>().state;
    if (cartState is CartLoadedState) {
      final totalPrice = isCartFlow
          ? context.read<CartCubit>().getCartTotal()
          : (widget.product?.price ?? 0.0) * 1;

      return SafeArea(
        child: Scaffold(
          backgroundColor: Colors.grey.shade200,
          appBar: AppBar(
            backgroundColor: Colors.grey.shade200,
            leading: IconButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => BottomNavBar()),
                );
              },
              icon: Icon(Icons.arrow_back_ios_new_rounded, size: 20),
            ),
            title: Text(
              "Payment",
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
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Ready to ship",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 10),
                            isCartFlow
                                ? _buildCartFlow()
                                : _buildSingleProductFlow(),
                          ],
                        ),
                        SizedBox(height: 20),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Address",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 10),
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(color: Colors.grey.shade300),
                              ),
                              padding: EdgeInsets.symmetric(
                                horizontal: 15,
                                vertical: 15,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        "Deliver to: ",
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16,
                                        ),
                                      ),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 1,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.blue.shade50,
                                          borderRadius: BorderRadius.circular(
                                            6,
                                          ),
                                          border: Border.all(
                                            color: Colors.blue.shade900,
                                          ),
                                        ),
                                        child: Text(
                                          "Home",
                                          style: TextStyle(
                                            color: Colors.blue.shade900,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 10),
                                  FutureBuilder<String?>(
                                    future: _location,
                                    builder: (context, snapshot) {
                                      if (snapshot.connectionState ==
                                          ConnectionState.waiting) {
                                        return Text(
                                          "Loading...",
                                          style: TextStyle(
                                            color: Colors.grey,
                                            fontSize: 15,
                                          ),
                                        );
                                      } else if (snapshot.hasError) {
                                        return Text(
                                          "Error",
                                          style: TextStyle(
                                            color: Colors.red,
                                            fontSize: 15,
                                          ),
                                        );
                                      } else {
                                        final location =
                                            snapshot.data ?? "Add your address";
                                        return Padding(
                                          padding: const EdgeInsets.only(
                                            left: 5,
                                          ),
                                          child: Text(
                                            location,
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
                          ],
                        ),
                        SizedBox(height: 20),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Payment method",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 10),
                            TabBar(
                              splashBorderRadius: BorderRadius.circular(15),
                              splashFactory: NoSplash.splashFactory,
                              labelColor: Colors.black,
                              unselectedLabelColor: Colors.grey,
                              dividerColor: Colors.transparent,
                              controller: _tabController,
                              indicator: BoxDecoration(
                                border: Border.all(
                                  color: Colors.grey.shade300,
                                  style: BorderStyle.solid,
                                ),
                                borderRadius: BorderRadius.circular(15),
                                color: Colors.white,
                              ),
                              tabs: [
                                Tab(
                                  height:
                                      MediaQuery.of(context).size.height * 0.14,
                                  child: Padding(
                                    padding: EdgeInsets.all(15),
                                    child: Column(
                                      children: [
                                        Row(
                                          children: [
                                            Icon(Icons.credit_card, size: 20),
                                            SizedBox(width: 5),
                                            Text(
                                              "Card",
                                              style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 10),
                                        Text(
                                          "Pay securely using your debit or credit card.",
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Tab(
                                  height:
                                      MediaQuery.of(context).size.height * 0.14,
                                  child: Padding(
                                    padding: EdgeInsets.all(15),
                                    child: Column(
                                      children: [
                                        Row(
                                          children: [
                                            Icon(Icons.credit_card, size: 20),
                                            SizedBox(width: 5),
                                            Text(
                                              "Bank Transfer",
                                              style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 10),
                                        Text(
                                          "Transfer your money directly to your bank account.",
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 20),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.20,
                              child: TabBarView(
                                controller: _tabController,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Debit/Credit Card",
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Container(
                                        decoration: BoxDecoration(
                                          color: _selectedCard == 0
                                              ? Colors.white
                                              : Colors.transparent,
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                          border: Border.all(
                                            color: Colors.grey.shade300,
                                            style: BorderStyle.solid,
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            Radio<int>(
                                              activeColor: Colors.black,
                                              value: 0,
                                              groupValue: _selectedCard,
                                              onChanged: (value) {
                                                setState(() {
                                                  _selectedCard = value!;
                                                });
                                              },
                                            ),
                                            Text("Visa"),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Container(
                                        decoration: BoxDecoration(
                                          color: _selectedCard == 1
                                              ? Colors.white
                                              : Colors.transparent,
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                          border: Border.all(
                                            color: Colors.grey.shade300,
                                            style: BorderStyle.solid,
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            Radio<int>(
                                              activeColor: Colors.black,
                                              value: 1,
                                              groupValue: _selectedCard,
                                              onChanged: (value) {
                                                setState(() {
                                                  _selectedCard = value!;
                                                });
                                              },
                                            ),
                                            Text("Mastercard"),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  Center(
                                    child: Text(
                                      "Service is coming soon.",
                                      style: TextStyle(color: Colors.grey),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _isLoading = true;
                    });
                    Future.delayed(Duration(seconds: 3), () {
                      final paymentMethod = _tabController.index == 0
                          ? "Card"
                          : "Bank Transfer";
                      final order = OrderHisModel(
                        id: DateTime.now().millisecondsSinceEpoch.toString(),
                        products: isCartFlow
                            ? widget.cartItems ?? []
                            : [
                                CartEntity(
                                  id: widget.product!.id,
                                  title: widget.product!.title,
                                  price: widget.product!.price,
                                  quantity: 1,
                                  imageUrl: widget.product!.imageUrl,
                                  rating: widget.product!.rating,
                                ),
                              ],
                        paymentMethod: paymentMethod,
                        dateTime: DateTime.now(),
                        totalPrice: totalPrice,
                      );
                      context.read<OrderHisCubit>().addItemToHis(order);
                      setState(() {
                        _isLoading = false;
                      });
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => OrderedPage(
                            deliveryFee: widget.deliveryFee,
                            discount: widget.discount,
                            paymentMethod: _tabController.index == 0
                                ? "Card"
                                : "Bank Transfer",
                          ),
                        ),
                      );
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
                              "Pay  ₹${(totalPrice - (widget.discount ?? 0.0) + (widget.deliveryFee ?? 0)).toStringAsFixed(2)}",
                              style: TextStyle(color: Colors.white),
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
    return SizedBox.shrink();
  }

  Widget _buildSingleProductFlow() {
    return ProductTile1(product: widget.product);
  }

  Widget _buildCartFlow() {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.15,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: widget.cartItems!.length,
        itemBuilder: (context, index) {
          final cartItem = widget.cartItems![index];
          return ProductTile1(cartItem: cartItem);
        },
      ),
    );
  }
}

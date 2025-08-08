import 'dart:ui';
import 'package:ecommerce_bloc/core/utils/enums/category.dart';
import 'package:ecommerce_bloc/core/utils/location_dialog.dart';
import 'package:ecommerce_bloc/core/utils/location_service.dart';
import 'package:ecommerce_bloc/core/utils/models/product.dart';
import 'package:ecommerce_bloc/features/home/presentation/cubit/product_state.dart';
import 'package:ecommerce_bloc/features/home/presentation/widgets/product_tile.dart';
import 'package:ecommerce_bloc/features/home/presentation/widgets/search_delegate.dart';
import 'package:ecommerce_bloc/features/home/presentation/widgets/tab_bar_delegate.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import '../../../../core/constants/api_constant.dart';
import '../cubit/product_cubit.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> with TickerProviderStateMixin {
  late final TabController _tabController;
  late final TextEditingController _locationController;
  late Future<String?> _locationFuture;
  late FocusNode _searchFocusNode;
  late AnimationController _lottieCon1;

  @override
  void initState() {
    super.initState();
    _locationFuture = LocationService().getLocation();
    context.read<ProductCubit>().fetchProducts(ApiConstants.products);
    _tabController = TabController(length: 5, vsync: this);
    _locationController = TextEditingController();
    _searchFocusNode = FocusNode();
    _lottieCon1 = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
    _locationController.dispose();
    _searchFocusNode.dispose();
    _lottieCon1.dispose();
  }

  void saveLocation() async {
    if (_locationController.text.isEmpty) {
      Fluttertoast.showToast(msg: "Provide your location");
      return;
    }
    await LocationService().saveLocation(_locationController.text);
    setState(() {
      _locationFuture = LocationService().getLocation();
    });
    Navigator.pop(context);
  }

  void openLocationDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return LocationDialog(
          controller: _locationController,
          onCancel: () => Navigator.pop(context),
          onSave: saveLocation,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width * 0.02,
          ),
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: openLocationDialog,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.home_rounded, color: Colors.black),
                                SizedBox(width: 5),
                                Text(
                                  "Home",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            FutureBuilder<String?>(
                              future: _locationFuture,
                              builder: (context, snapshot) {
                                if (snapshot.connectionState ==
                                    ConnectionState.waiting) {
                                  return Text("Loading...");
                                }
                                if (snapshot.hasError) {
                                  return Text("Error loading location");
                                }
                                final location =
                                    snapshot.data ?? "Add your address";
                                return Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.circle,
                                      color: Colors.red.shade900,
                                      size: 8,
                                    ),
                                    SizedBox(width: 5),
                                    Expanded(
                                      child: Text(
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        location,
                                        style: GoogleFonts.lato(
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Text(
                      "Zayno",
                      style: GoogleFonts.fascinate(
                        fontSize: 25,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: MediaQuery.of(context).size.width * 0.02,
                ),
              ),
              SliverPersistentHeader(
                pinned: true,
                delegate: SearchFieldDelegate(
                  TextField(
                    focusNode: _searchFocusNode,
                    onTapOutside: (event) {
                      _searchFocusNode.unfocus();
                    },
                    cursorColor: Colors.black,
                    style: TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.grey.shade300,
                          style: BorderStyle.solid,
                        ),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(
                          color: Colors.grey.shade300,
                          style: BorderStyle.solid,
                        ),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: EdgeInsets.zero,
                      labelText: "Search Products",
                      labelStyle: TextStyle(color: Colors.grey),
                      border: InputBorder.none,
                      prefixIcon: Icon(
                        Icons.search,
                        color: Colors.black,
                        size: 22,
                      ),
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  child: Lottie.asset(
                    "lib/core/utils/assets/animations/Black Friday Big Sale.json",
                  ),
                ),
              ),
              BlocBuilder<ProductCubit, ProductState>(
                builder: (context, state) {
                  if (state is ProductLoadingState) {
                    return SliverToBoxAdapter(
                      child: Center(
                        child: SizedBox(
                          height: 25,
                          width: 25,
                          child: CircularProgressIndicator(
                            color: Colors.black,
                            strokeWidth: 3,
                          ),
                        ),
                      ),
                    );
                  } else if (state is ProductLoadedState) {
                    if (state.products.isEmpty) {
                      return SliverToBoxAdapter(
                        child: Center(
                          child: Text(
                            "No products found.",
                            style: GoogleFonts.lato(
                              fontSize: 15,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      );
                    }
                    final groupedProducts = context
                        .read<ProductCubit>()
                        .groupProductsByCategory(state.products);

                    return SliverList(
                      delegate: SliverChildBuilderDelegate((context, index) {
                        final category = groupedProducts.keys.elementAt(
                          index ~/ 2,
                        );
                        final products = groupedProducts[category]!;

                        if (index.isEven) {
                          // Category title
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Text(
                              Product.getCategoryLabel(category),
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          );
                        } else {
                          return GridView.builder(
                            physics: NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  childAspectRatio: 0.9,
                                ),
                            itemCount: products.length,
                            itemBuilder: (context, productIndex) {
                              return ProductTile(
                                product: products[productIndex],
                              );
                            },
                          );
                        }
                      }, childCount: groupedProducts.length * 2),
                    );
                  } else if (state is ProductErrorState) {
                    return SliverToBoxAdapter(
                      child: Center(
                        child: Text("Error: ${state.errorMessage}"),
                      ),
                    );
                  } else {
                    return SliverToBoxAdapter(child: SizedBox.shrink());
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

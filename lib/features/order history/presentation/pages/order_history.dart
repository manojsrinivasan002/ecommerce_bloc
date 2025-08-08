import 'package:ecommerce_bloc/features/order%20history/presentation/cubit/order_his_cubit.dart';
import 'package:ecommerce_bloc/features/order%20history/presentation/cubit/order_his_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../widgets/order_his_tile.dart';

class OrderHistory extends StatefulWidget {
  const OrderHistory({super.key});

  @override
  State<OrderHistory> createState() => _OrderHistoryState();
}

class _OrderHistoryState extends State<OrderHistory> {
  @override
  void initState() {
    super.initState();
    context.read<OrderHisCubit>().loadOrderHis();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Colors.grey.shade100,
        automaticallyImplyLeading: false,
        title: const Text(
          "Orders",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
      body: BlocBuilder<OrderHisCubit, OrderHisState>(
        builder: (context, state) {
          if (state is OrderHisLoadingState) {
            return Center(
              child: SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  color: Colors.black,
                  strokeWidth: 3,
                ),
              ),
            );
          } else if (state is OrderHisLoadedState) {
            if (state.orders.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.receipt_long_outlined,
                      color: Colors.grey.shade400,
                      size: 60,
                    ),
                    SizedBox(height: 16),
                    Text(
                      "No orders yet",
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Your orders will appear here",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade400,
                      ),
                    ),
                  ],
                ),
              );
            }
            return ListView.builder(
              itemCount: state.orders.length,
              itemBuilder: (context, index) {
                final order = state.orders[index];
                return OrderHisTile(order: order);
              },
            );
          } else if (state is OrderHisErrorState) {
            return Center(child: Text("Error ${state.errorMsg}"));
          }
          return SizedBox.shrink();
        },
      ),
    );
  }

  // Color _getStatusColor(String paymentMethod) {
  //   switch (paymentMethod.toLowerCase()) {
  //     case 'card':
  //       return Colors.blue.shade600;
  //     case 'bank transfer':
  //       return Colors.green.shade600;
  //     default:
  //       return Colors.grey.shade600;
  //   }
  // }
}

import 'package:ecommerce_bloc/features/order%20history/data/model/order_his_model.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class OrderHisTile extends StatefulWidget {
  final OrderHisModel order;
  const OrderHisTile({super.key, required this.order});

  @override
  State<OrderHisTile> createState() => _OrderHisTileState();
}

class _OrderHisTileState extends State<OrderHisTile> {
  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat('MMM dd').format(widget.order.dateTime);
    final formattedTime = DateFormat('hh:mm a').format(widget.order.dateTime);

    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width * 0.05,
            vertical: MediaQuery.of(context).size.width * 0.05,
          ),
          margin: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width * 0.05,
            vertical: MediaQuery.of(context).size.width * 0.01,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(child: Text("Order Id")),
                  Text("#${widget.order.id.substring(0, 8)}"),
                ],
              ),
              SizedBox(height: 15),
              ...widget.order.products.asMap().entries.map((entry) {
                final index = entry.key;
                final product = entry.value;
                final isLastProduct = index == widget.order.products.length - 1;
                return Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.blue.shade50,
                          ),
                          child:
                              widget.order.icon ??
                              Icon(Icons.layers, color: Colors.blue.shade900),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 10),
                              Row(
                                children: [
                                  Text(
                                    "Qty: ${product.quantity}",
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                  SizedBox(width: 15),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.calendar_today,
                                        size: 15,
                                        color: Colors.grey,
                                      ),
                                      SizedBox(width: 5),
                                      Text(
                                        formattedDate,
                                        style: TextStyle(color: Colors.grey),
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 15),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.access_time_outlined,
                                        size: 15,
                                        color: Colors.grey,
                                      ),
                                      SizedBox(width: 5),
                                      Text(
                                        formattedTime,
                                        style: TextStyle(color: Colors.grey),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    if (!isLastProduct) Divider(),
                  ],
                );
              }).toList(),
            ],
          ),
        ),
      ],
    );
  }
}

import 'package:ecommerce_bloc/features/order%20history/data/model/order_his_model.dart';
import 'package:equatable/equatable.dart';

class OrderHisState extends Equatable {
  @override
  List<Object?> get props => [];
}

class OrderHisInitState extends OrderHisState {}

class OrderHisLoadingState extends OrderHisState {}

class OrderHisLoadedState extends OrderHisState {
  final List<OrderHisModel> orders;
  OrderHisLoadedState({required this.orders});
  @override
  List<Object?> get props => [orders];
}

class OrderHisErrorState extends OrderHisState {
  final String errorMsg;
  OrderHisErrorState({required this.errorMsg});
  @override
  List<Object?> get props => [errorMsg];
}

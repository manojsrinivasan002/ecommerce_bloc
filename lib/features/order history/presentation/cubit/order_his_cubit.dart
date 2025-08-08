import 'package:bloc/bloc.dart';
import 'package:ecommerce_bloc/features/order%20history/data/model/order_his_model.dart';
import 'package:ecommerce_bloc/features/order%20history/domain/usecase/order_his_usecase.dart';
import 'package:ecommerce_bloc/features/order%20history/presentation/cubit/order_his_state.dart';

class OrderHisCubit extends Cubit<OrderHisState> {
  final OrderHisUsecase orderHisUsecase;
  OrderHisCubit(this.orderHisUsecase) : super(OrderHisInitState());

  Future<void> loadOrderHis() async {
    emit(OrderHisLoadingState());
    try {
      final items = await orderHisUsecase.getOrderHis();
      emit(OrderHisLoadedState(orders: items));
    } catch (e) {
      emit(OrderHisErrorState(errorMsg: "Error: $e"));
    }
  }

  Future<void> addItemToHis(OrderHisModel item) async {
    emit(OrderHisLoadingState());
    try {
      await orderHisUsecase.addItemToHis(item);
      await loadOrderHis();
    } catch (e) {
      emit(OrderHisErrorState(errorMsg: "Error: $e"));
    }
  }
}

import 'package:ecommerce_bloc/features/order%20history/data/model/order_his_model.dart';

abstract class OrderHisRepoAb {
  Future<void> addItemToHis(OrderHisModel item);

  Future<List<OrderHisModel>> getOrderHis();
}

import 'package:ecommerce_bloc/features/order%20history/data/datasource/order_his_ds.dart';
import 'package:ecommerce_bloc/features/order%20history/data/model/order_his_model.dart';
import 'package:ecommerce_bloc/features/order%20history/domain/repo%20%20ab/order_his_repo_ab.dart';

class OrderHisRepoImp extends OrderHisRepoAb {
  final OrderHisDs orderHisDs;

  OrderHisRepoImp(this.orderHisDs);

  @override
  Future<void> addItemToHis(OrderHisModel item) async {
    await orderHisDs.addItemToHis(item);
  }

  @override
  Future<List<OrderHisModel>> getOrderHis() async {
    return orderHisDs.getOrderHis();
  }
}

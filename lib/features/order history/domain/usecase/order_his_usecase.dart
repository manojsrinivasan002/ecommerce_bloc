import 'package:ecommerce_bloc/features/order%20history/data/model/order_his_model.dart';
import 'package:ecommerce_bloc/features/order%20history/domain/repo%20%20ab/order_his_repo_ab.dart';

class OrderHisUsecase {
  final AddItemToHisUsecase addItemToHis;
  final GerOrderHisUsecase getOrderHis;

  OrderHisUsecase({required this.addItemToHis, required this.getOrderHis});
}

class AddItemToHisUsecase {
  final OrderHisRepoAb orderHisRepoAb;

  AddItemToHisUsecase(this.orderHisRepoAb);

  Future<void> call(OrderHisModel item) async {
    await orderHisRepoAb.addItemToHis(item);
  }
}

class GerOrderHisUsecase {
  final OrderHisRepoAb orderHisRepoAb;

  GerOrderHisUsecase(this.orderHisRepoAb);

  Future<List<OrderHisModel>> call() async {
    return orderHisRepoAb.getOrderHis();
  }
}

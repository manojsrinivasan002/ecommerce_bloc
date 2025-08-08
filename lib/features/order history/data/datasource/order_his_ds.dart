import 'package:ecommerce_bloc/features/order%20history/data/model/order_his_model.dart';
import 'package:hive/hive.dart';

class OrderHisDs {
  final _myBox = Hive.box("order_his_database");

  Future<void> addItemToHis(OrderHisModel item) async {
    await _myBox.add(item);
  }

  List<OrderHisModel> getOrderHis() {
    return _myBox.values.cast<OrderHisModel>().toList();
  }
}

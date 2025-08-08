import 'package:ecommerce_bloc/core/utils/models/product.dart';
import 'package:hive/hive.dart';

class FavDatasource {
  final _myBox = Hive.box("fav_database");

  // add to fav
  Future<void> addToFav(Product product) async {
    await _myBox.put(product.id, product);
  }

  // read fav
  Future<List<Product>> readFav() async {
    return _myBox.values.toList().cast<Product>();
  }

  // remove from fav
  Future<void> removeFromFav(int key) async {
    await _myBox.delete(key);
  }
}

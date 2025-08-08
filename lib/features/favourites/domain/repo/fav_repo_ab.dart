import 'package:ecommerce_bloc/core/utils/models/product.dart';

abstract class FavRepoAb {
  Future<void> addToFav(Product product);

  Future<List<Product>> readFav();

  Future<void> removeFromFav(Product product);
}

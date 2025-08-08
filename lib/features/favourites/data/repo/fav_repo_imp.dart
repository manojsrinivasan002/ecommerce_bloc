import 'package:ecommerce_bloc/core/utils/models/product.dart';
import 'package:ecommerce_bloc/features/favourites/data/datasource/fav_datasource.dart';
import 'package:ecommerce_bloc/features/favourites/domain/repo/fav_repo_ab.dart';

class FavRepoImp extends FavRepoAb {
  final FavDatasource favDatasource;

  FavRepoImp(this.favDatasource);

  @override
  Future<void> addToFav(Product product) async {
    await favDatasource.addToFav(product);
  }

  @override
  Future<List<Product>> readFav() async {
    return favDatasource.readFav();
  }

  @override
  Future<void> removeFromFav(Product product) async {
    await favDatasource.removeFromFav(product.id!);
  }
}

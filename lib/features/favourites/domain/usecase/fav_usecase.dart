import 'package:ecommerce_bloc/core/utils/models/product.dart';
import 'package:ecommerce_bloc/features/favourites/domain/repo/fav_repo_ab.dart';

class FavUsecase {
  final AddToFavUsecase addToFav;
  final ReadFavUsecase readFav;
  final RemoveFromFavUsecase removeFromFav;

  FavUsecase({
    required this.addToFav,
    required this.readFav,
    required this.removeFromFav,
  });
}

class AddToFavUsecase {
  final FavRepoAb favRepoAb;

  AddToFavUsecase(this.favRepoAb);

  Future<void> call(Product product) async {
    await favRepoAb.addToFav(product);
  }
}

class ReadFavUsecase {
  final FavRepoAb favRepoAb;

  ReadFavUsecase(this.favRepoAb);

  Future<List<Product>> call() {
    return favRepoAb.readFav();
  }
}

class RemoveFromFavUsecase {
  final FavRepoAb favRepoAb;

  RemoveFromFavUsecase(this.favRepoAb);

  Future<void> call(Product product) async {
    await favRepoAb.removeFromFav(product);
  }
}

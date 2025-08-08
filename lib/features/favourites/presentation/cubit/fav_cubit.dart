import 'package:bloc/bloc.dart';
import 'package:ecommerce_bloc/core/utils/models/product.dart';
import 'package:ecommerce_bloc/features/favourites/domain/usecase/fav_usecase.dart';
import 'package:ecommerce_bloc/features/favourites/presentation/cubit/fav_state.dart';

class FavCubit extends Cubit<FavState> {
  final FavUsecase favUsecase;
  FavCubit(this.favUsecase) : super(FavInitState()) {
    loadFav();
  }

  Future<void> loadFav() async {
    emit(FavLoadingState());
    try {
      final items = await favUsecase.readFav();
      emit(FavLoadedState(products: items));
    } catch (e) {
      emit(FavErrorState(errorMessage: 'Failed to load fav: $e'));
    }
  }

  bool isItemInFav(int? productId) {
    if (state is FavLoadedState) {
      return (state as FavLoadedState).products.any(
        (item) => item.id == productId,
      );
    } else {
      return false;
    }
  }

  Future<void> toggleFav(Product product) async {
    try {
      if (isItemInFav(product.id)) {
        if (state is FavLoadedState) {
          final favItems = (state as FavLoadedState).products;
          final favItem = favItems.firstWhere((item) => item.id == product.id);
          await favUsecase.removeFromFav(favItem);
          await loadFav();
        }
      } else {
        await favUsecase.addToFav(product);
        await loadFav();
      }
    } catch (e) {
      emit(FavErrorState(errorMessage: "Error: $e"));
    }
  }
}

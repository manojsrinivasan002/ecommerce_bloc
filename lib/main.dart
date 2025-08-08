import 'package:ecommerce_bloc/core/network/network_service.dart';
import 'package:ecommerce_bloc/core/utils/bottom_nav_bar.dart';
import 'package:ecommerce_bloc/core/utils/enums/category.dart';
import 'package:ecommerce_bloc/core/utils/models/product.dart';
import 'package:ecommerce_bloc/core/utils/models/rating.dart';
import 'package:ecommerce_bloc/features/cart/data/datasource/cart_datasource.dart';
import 'package:ecommerce_bloc/features/cart/data/model/cart_model.dart';
import 'package:ecommerce_bloc/features/cart/data/repo/repo_imp.dart';
import 'package:ecommerce_bloc/features/cart/domain/entity/cart_entity.dart';
import 'package:ecommerce_bloc/features/cart/domain/usecase/cart_usecase.dart';
import 'package:ecommerce_bloc/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:ecommerce_bloc/features/favourites/data/datasource/fav_datasource.dart';
import 'package:ecommerce_bloc/features/favourites/data/repo/fav_repo_imp.dart';
import 'package:ecommerce_bloc/features/favourites/domain/usecase/fav_usecase.dart';
import 'package:ecommerce_bloc/features/favourites/presentation/cubit/fav_cubit.dart';
import 'package:ecommerce_bloc/features/home/data/datasource/product_ds.dart';
import 'package:ecommerce_bloc/features/home/data/repo%20imp/product_repo_imp.dart';
import 'package:ecommerce_bloc/features/home/domain/usecases/product_usecase.dart';
import 'package:ecommerce_bloc/features/home/presentation/cubit/product_cubit.dart';
import 'package:ecommerce_bloc/features/order%20history/data/datasource/order_his_ds.dart';
import 'package:ecommerce_bloc/features/order%20history/data/model/order_his_model.dart';
import 'package:ecommerce_bloc/features/order%20history/data/repo%20imp/order_his_repo_imp.dart';
import 'package:ecommerce_bloc/features/order%20history/domain/usecase/order_his_usecase.dart';
import 'package:ecommerce_bloc/features/order%20history/presentation/cubit/order_his_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:provider/provider.dart';
import 'package:ecommerce_bloc/core/utils/location_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(ProductAdapter());
  Hive.registerAdapter(CategoryAdapter());
  Hive.registerAdapter(RatingAdapter());
  Hive.registerAdapter(CartModelAdapter());
  Hive.registerAdapter(OrderHisModelAdapter());
  Hive.registerAdapter(CartEntityAdapter());
  await Hive.openBox("cart_database");
  await Hive.openBox("fav_database");
  await Hive.openBox("order_his_database");
  runApp(
    MultiProvider(
      providers: [Provider<LocationService>(create: (_) => LocationService())],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => ProductCubit(
              ProductUseCase(ProductRepoImp(ProductDsImpl(NetworkService()))),
            ),
          ),
          BlocProvider(
            create: (context) => CartCubit(
              CartUsecase(
                addCartItem: AddCartItemUsecase(RepoImp(CartDatasource())),
                readCart: ReadCartUsecase(RepoImp(CartDatasource())),
                updateCartItem: UpdateCartItemUsecase(
                  RepoImp(CartDatasource()),
                ),
                deleteCartItem: DeleteCartItemUsecase(
                  RepoImp(CartDatasource()),
                ),
                clearCart: ClearCartUsecase(RepoImp(CartDatasource())),
              ),
            ),
          ),
          BlocProvider(
            create: (context) => FavCubit(
              FavUsecase(
                addToFav: AddToFavUsecase(FavRepoImp(FavDatasource())),
                readFav: ReadFavUsecase(FavRepoImp(FavDatasource())),
                removeFromFav: RemoveFromFavUsecase(
                  FavRepoImp(FavDatasource()),
                ),
              ),
            ),
          ),
          BlocProvider(
            create: (context) => OrderHisCubit(
              OrderHisUsecase(
                addItemToHis: AddItemToHisUsecase(
                  OrderHisRepoImp(OrderHisDs()),
                ),
                getOrderHis: GerOrderHisUsecase(OrderHisRepoImp(OrderHisDs())),
              ),
            ),
          ),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: BottomNavBar(),
      debugShowCheckedModeBanner: false,
    );
  }
}

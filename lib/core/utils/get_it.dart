import 'package:get_it/get_it.dart';


final getit = GetIt.instance;
void setUpServiceLocator() {
//   getit.registerSingleton<HomeRepo>(HomeRepoImpl());
//   getit.registerSingleton<FavRepo>(FavRepoImpl());

//   getit.registerSingleton<CartCubit>(CartCubit(getit.get<HomeRepo>()));

//   getit.registerSingleton<CategoriesCubit>(
//       CategoriesCubit(getit.get<HomeRepo>()));

//   getit.registerSingleton<ProductsCubit>(ProductsCubit(getit.get<HomeRepo>()));

//   getit.registerSingleton<ProfileCubit>(ProfileCubit(getit.get<HomeRepo>()));

  // getit.registerSingleton<CategoriesCubit>(
  //     CategoriesCubit(getit.get<HomeRepo>()));

  // getit.registerSingleton<FirebaseAuthServices>(FirebaseAuthServices());
  // getit.registerSingleton<DatabaseService>(FireStoreService());
  // getit.registerSingleton<AuthRepo>(
  //     AuthRepoImpl(getit.get<FirebaseAuthServices>(), getit.get<DatabaseService>()));
  // getit.registerSingleton<ApiServices>(ApiServices(Dio()));
  // getit.registerSingleton<SearchRepoImpl>(SearchRepoImpl(apiServices: ApiServices(Dio())));

  // getit.registerSingleton<HomeRepoImpl>(HomeRepoImpl(getit.get<ApiServices>()));
}

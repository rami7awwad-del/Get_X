import 'package:get/get.dart';
import 'package:my_task/fetch/categories_screen/presentation/categories_screen.dart';
import 'package:my_task/fetch/categories_screen/presentation/details_test_screen.dart';
import '../../core/bindings/app_bindings.dart';


abstract class AppPages {
  static const  categories = "/categories";
  static const  details_test = '/details_test';

  static final pages = [
    GetPage(
      name: details_test,
      page: () => const DetailsTestScreen(),
    ),
    GetPage(
      name: categories,
      page: () => CategoriesScreen(),
      binding: AppBindings(), 
    ),
  ];
}
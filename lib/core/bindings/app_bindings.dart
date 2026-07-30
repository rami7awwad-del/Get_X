import 'package:get/get.dart';
import '../../fetch/categories_screen/controller/categories_controller.dart';
import '../services/remote_api_service_dummy.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    // 1. حقن السيرفس
    Get.put(RemoteService());

    // 2. حقن المتحكم (هذا السطر هو المفتاح لحل المشكلة)
    Get.put(CategoriesController());
  }
}
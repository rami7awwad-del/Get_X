import 'package:get/get.dart';
import '../../../core/models/category.dart';
import '../../../core/models/enums/state_value.dart';
import '../../../core/services/remote_api_service_dummy.dart';

class CategoriesController extends GetxController {
  RxList<CategoryModel> loadedCategories = <CategoryModel>[].obs;
  

  RemoteService remoteService = Get.find<RemoteService>();

  Rx<StateValue> loadCategoriesState = StateValue.init.obs;
  Rx<StateValue> addCategoryState = StateValue.init.obs;
  Rx<StateValue> editCategoryState = StateValue.init.obs;
  Rx<StateValue> deleteCategoryState = StateValue.init.obs;

  
  Future<void> loadCategoriesFromBackend() async {
    loadCategoriesState.value = StateValue.loading;
    try {
      List<CategoryModel> categories = await remoteService.get("/categories");
      loadCategoriesState.value = StateValue.loaded;
      loadedCategories.assignAll(categories);
    } catch (e) {
      loadCategoriesState.value = StateValue.error;
    }
  }

  // 2. إضافة تصنيف جديد
  Future<void> addCategoryToBackend(CategoryModel category) async {
    addCategoryState.value = StateValue.loading;
    try {
      CategoryModel addedCategory = await remoteService.post("/categories", category);
      addCategoryState.value = StateValue.loaded;
      loadedCategories.add(addedCategory);
    } catch (e) {
      addCategoryState.value = StateValue.error;
    }
  }

  // 3. تعديل أول تصنيف
  Future<void> editFirstCategoryToBackend(CategoryModel updatedCategory) async {
    if (loadedCategories.isEmpty) return;
    
    editCategoryState.value = StateValue.loading;
    try {
      CategoryModel edited = await remoteService.put("/categories", updatedCategory);
      editCategoryState.value = StateValue.loaded;
      loadedCategories[0] = edited;
    } catch (e) {
      editCategoryState.value = StateValue.error;
    }
  }

  
  Future<void> deleteFirstCategoryFromBackend() async {
    if (loadedCategories.isEmpty) return;

    deleteCategoryState.value = StateValue.loading;
    try {
      bool isSuccess = await remoteService.delete("/categories", loadedCategories[0].id);
      if (isSuccess) {
        deleteCategoryState.value = StateValue.loaded;
        loadedCategories.removeAt(0);
      } else {
        deleteCategoryState.value = StateValue.error;
      }
    } catch (e) {
      deleteCategoryState.value = StateValue.error;
    }
  }
}
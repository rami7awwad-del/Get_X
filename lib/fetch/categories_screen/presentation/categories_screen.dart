import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_task/core/models/category.dart';
import 'package:my_task/core/models/enums/state_value.dart';
import 'package:my_task/core/routing/app_getx_routes.dart';
import 'package:my_task/fetch/categories_screen/controller/categories_controller.dart';

class CategoriesScreen extends StatelessWidget {
  CategoriesScreen({super.key});

  final CategoriesController controller = Get.find<CategoriesController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Categories"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Center(
                child: Row(
                  children: [
                    Obx(
                      () => ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          foregroundColor: Colors.white,
                        ),
                        onPressed:
                            () => controller.loadCategoriesFromBackend(),
                        icon:
                            controller.loadCategoriesState.value ==
                                    StateValue.loading
                                ? const SizedBox(
                                  width: 14,
                                  height: 14,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                                : const Icon(Icons.refresh, size: 16),
                        label: const Text("Load"),
                      ),
                    ),
                    const SizedBox(width: 6),

                    Obx(
                      () => ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          final newCategory = CategoryModel(
                            id: controller.loadedCategories.value.length + 1,
                            name: "New Item",
                          );
                          controller.addCategoryToBackend(newCategory);
                        },
                        icon:
                            controller.addCategoryState.value ==
                                    StateValue.loading
                                ? const SizedBox(
                                  width: 14,
                                  height: 14,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                                : const Icon(Icons.add, size: 16),
                        label: const Text("Add"),
                      ),
                    ),
                    const SizedBox(width: 6),

                    Obx(
                      () => ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          if (controller.loadedCategories.value.isNotEmpty) {
                            final updated = CategoryModel(
                              id: controller.loadedCategories.value[0].id,
                              name: "Updated",
                            );
                            controller.editFirstCategoryToBackend(updated);
                          }
                        },
                        icon:
                            controller.editCategoryState.value ==
                                    StateValue.loading
                                ? const SizedBox(
                                  width: 14,
                                  height: 14,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                                : const Icon(Icons.edit, size: 16),
                        label: const Text("Update First"),
                      ),
                    ),
                    const SizedBox(width: 6),

                    Obx(
                      () => ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                        ),
                        onPressed:
                            () => controller.deleteFirstCategoryFromBackend(),
                        icon:
                            controller.deleteCategoryState.value ==
                                    StateValue.loading
                                ? const SizedBox(
                                  width: 14,
                                  height: 14,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                                : const Icon(Icons.delete, size: 16),
                        label: const Text("Delete First"),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 10),

            Obx(
              () => Text(
                "Categories (${controller.loadedCategories.value.length})",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ),

            const SizedBox(height: 30),

            Obx(() {
              switch (controller.loadCategoriesState.value) {
                case StateValue.init:
                  return const Center(child: Text("Press Load Categories"));

                case StateValue.loading:
                  return const Center(child: CupertinoActivityIndicator());

                case StateValue.loaded:
                  if (controller.loadedCategories.value.isEmpty) {
                    return const Center(child: Text("No Categories Available"));
                  }

                  return SizedBox(
                    height: 110,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: controller.loadedCategories.value.length,
                      itemBuilder: (_, index) {
                        final category =
                            controller.loadedCategories.value[index];

                        return Container(
                          width: 85,
                          margin: const EdgeInsets.only(right: 10),
                          padding: const EdgeInsets.symmetric(
                            vertical: 8,
                            horizontal: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                category.icon ?? Icons.category_outlined,
                                color: Colors.purple,
                                size: 28,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                category.name,
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                "ID: ${category.id}",
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  );

                case StateValue.error:
                  return const Center(child: Text("Something went wrong"));
              }
            }),

            const SizedBox(height: 50),

             Container(
              height: 100,width:300,
              child: Expanded(
                child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange.shade800,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Get.toNamed(AppPages.details_test);
                },
                icon: const Icon(Icons.arrow_forward, size: 16),
                label: const Text("Test Route"),
              ),    ),        ),
          ],
        ),
      ),
    );
  }
}
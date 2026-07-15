import 'package:flutter/material.dart';
import 'package:foodcategory_app/models/category.dart';
import 'package:foodcategory_app/widgets/category_grid_item.dart';
import 'package:foodcategory_app/screens/details_page.dart';

class MenuPage extends StatelessWidget {
  MenuPage({super.key});

  List<Category> categories = [];

  @override
  Widget build(BuildContext context) {
    categories = Category.getAllCategories();

    void selectFoodCategory(context, Category category) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (ctx) => DetailsPage(category: category)),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Select Food Category",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blueAccent,
      ),
      body: GridView(
        padding: const EdgeInsets.all(24),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 8.5 / 10,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
        ),
        children: [
          for (final category in categories)
            CategoryGridItem(
              category: category,
              onSelectCategory: () {
                selectFoodCategory(context, category);
              },
            ),
        ],
      ),
    );
  }
}

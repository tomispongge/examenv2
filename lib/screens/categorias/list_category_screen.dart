import 'package:examenv2/models/category.dart';
import 'package:examenv2/widgets/category/card_category.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../servicios/services.dart';
import 'package:examenv2/screens/screens.dart';

class ListCategoryScreen extends StatelessWidget {
  const ListCategoryScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final categoryService = Provider.of<CategoryService>(context);
    if (categoryService.isLoading) return Loadingscreen();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Listado de categorias'),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: categoryService.categories.length,
        itemBuilder: (BuildContext context, index) => GestureDetector(
          onTap: () {
            categoryService.SelectCategory = categoryService.categories[index]
                .copy();
            Navigator.pushNamed(context, 'edit_category');
          },
          child: CardCategory(category: categoryService.categories[index]),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          categoryService.SelectCategory = ListadoCat(
            categoryId: 0,
            categoryName: '',
            categoryState: '',
          );
          Navigator.pushNamed(context, 'edit_category');
        },
      ),
    );
  }
}

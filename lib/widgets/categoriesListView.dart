import 'package:flutter/material.dart';
import 'package:news_app/models/Category_model.dart';
import 'package:news_app/widgets/CategoryCard.dart';

class CategoriesListView extends StatelessWidget {
  const CategoriesListView({super.key});
  final List<CategoryModel> categories = const [
    CategoryModel(
      imageAseetUrl: "assets/business.avif",
      categoryName: "business",
    ),
    CategoryModel(
      imageAseetUrl: "assets/entertaiment.avif",
      categoryName: "entertainment",
    ),
    CategoryModel(
      imageAseetUrl: "assets/general.avif",
      categoryName: "general",
    ),
    CategoryModel(imageAseetUrl: "assets/health.avif", categoryName: "health"),
    CategoryModel(
      imageAseetUrl: "assets/science.avif",
      categoryName: "science",
    ),
    CategoryModel(imageAseetUrl: "assets/sports.avif", categoryName: "sports"),
    CategoryModel(
      imageAseetUrl: "assets/techonogy.avif",
      categoryName: "techonogy",
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: CategoryCard.height,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return CategoryCard(category: categories[index],);
        },
      ),
    );
  }
}

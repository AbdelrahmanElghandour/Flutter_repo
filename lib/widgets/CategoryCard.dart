import 'package:flutter/material.dart';
import 'package:news_app/models/Category_model.dart';
import 'package:news_app/screens/categoryView.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key, required this.category});

  static const double height = 100;

  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) {
              return CategoryView(category: category.categoryName);
            },
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(right: 16),
        child: Container(
          height: height,
          width: 200,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(category.imageAseetUrl),
              fit: BoxFit.fill,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Center(
            child: Text(
              category.categoryName,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

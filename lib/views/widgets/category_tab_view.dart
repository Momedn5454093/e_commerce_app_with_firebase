import 'package:flutter/material.dart';

import '../../models/category_model.dart';
class CategoryTabView extends StatelessWidget {
  const CategoryTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemBuilder: (BuildContext context, int index) {
        final category = dummyCategories[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 32.0),
          child: InkWell
            (
            onTap: () {},
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: category.bgColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(6.0),
                child: Column(
                  children: [
                    Text(
                      category.name,
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: category.textColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      "${category.productsCount} products",
                      style: Theme.of(
                        context,
                      ).textTheme.labelMedium?.copyWith(color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
      itemCount: dummyCategories.length,

    );
  }
}

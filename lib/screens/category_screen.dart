import 'package:flutter/material.dart';
import 'package:news_app/widgets/news_listviwe_builder.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key, required this.category});
  final String category;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: CustomScrollView(
            slivers: [NewsListviweBuilder(category: category)],
          ),
        ),
      ),
    );
  }
}

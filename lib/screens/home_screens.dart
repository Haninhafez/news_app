import 'package:flutter/material.dart';
import 'package:news_app/widgets/news_listviwe_builder.dart';
import 'package:news_app/widgets/list_category_item.dart';

class HomeScreens extends StatefulWidget {
  const HomeScreens({super.key});

  @override
  State<HomeScreens> createState() => _HomeScreensState();
}

class _HomeScreensState extends State<HomeScreens> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.transparent,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("News", style: TextStyle(color: Colors.black, fontSize: 25)),

            Text("Clouds", style: TextStyle(color: Colors.amber, fontSize: 25)),
          ],
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: ListCategoryItem()),

            NewsListviweBuilder(category: 'general'),
          ],
        ),
      ),
    );
  }
}

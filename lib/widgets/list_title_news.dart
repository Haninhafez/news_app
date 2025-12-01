import 'package:flutter/material.dart';
import 'package:news_app/models/articale_model.dart';
import 'package:news_app/widgets/open_article.dart';
import 'package:news_app/widgets/title_news.dart';

class ListTitleNews extends StatelessWidget {
  const ListTitleNews({super.key, required this.articales});
  final List<ArticaleModel> articales;

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return OpenArticle(url: articales[index].content);
                  },
                ),
              );
            },
            child: TitleNews(articaleModel: articales[index]),
          ),
        );
      }, childCount: articales.length),
    );
  }
}

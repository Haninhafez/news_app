import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:news_app/models/articale_model.dart';
import 'package:news_app/services/newservices.dart';
import 'package:news_app/widgets/list_title_news.dart';

class NewsListviweBuilder extends StatefulWidget {
  const NewsListviweBuilder({super.key, required this.category});
  final String category;

  @override
  State<NewsListviweBuilder> createState() => _NewsListviweBuilderState();
}

class _NewsListviweBuilderState extends State<NewsListviweBuilder> {
  @override
  late Future<List<ArticaleModel>> future;
  void initState() {
    // TODO: implement initState
    super.initState();
    future = Newservices(Dio()).getNews(category: widget.category);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return SliverToBoxAdapter(child: CupertinoActivityIndicator());
        } else if (snapshot.connectionState == ConnectionState.done) {
          return ListTitleNews(articales: snapshot.data!);
        } else {
          return SliverToBoxAdapter(child: Text("There is a error in page"));
        }
      },
    );
  }
}

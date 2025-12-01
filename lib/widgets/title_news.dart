import 'package:flutter/material.dart';
import 'package:news_app/models/articale_model.dart';

class TitleNews extends StatelessWidget {
  const TitleNews({super.key, required this.articaleModel});
  final ArticaleModel articaleModel;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 5,
      children: [
        ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(20),
          child: Image.network(
            articaleModel.image ??
                "https://thumbs.dreamstime.com/b/error-d-people-upset-metaphor-43976249.jpg",
            fit: BoxFit.cover,
            width: double.infinity,
            height: 200,
            errorBuilder: (context, error, stackTrace) {
              return Image.asset(
                "assets/images/image.png",
                fit: BoxFit.cover,
                width: double.infinity,
                height: 200,
              );
            },
          ),
        ),
        Text(
          articaleModel.title,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
          overflow: TextOverflow.ellipsis,
          maxLines: 2,
        ),
        Text(
          articaleModel.description ?? "No Description",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 18,
            color: Colors.black45,
          ),
        ),
      ],
    );
  }
}

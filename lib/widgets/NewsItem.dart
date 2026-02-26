import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/screens/web_view.dart';

class NewsItem extends StatelessWidget {
  const NewsItem({super.key, required this.newsData});

  final ArticleModel newsData;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (newsData.url != null && newsData.url!.isNotEmpty) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return WebViewScreen(url: newsData.url!);
              },
            ),
          );
        }
      },
      child: Column(
        children: [
          SizedBox(
            height: 250,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                newsData.image ??
                    "https://developers.elementor.com/docs/assets/img/elementor-placeholder-image.png",
                fit: BoxFit.cover,
              ),
            ),
          ),
          Text(
            newsData.title!,
            style: TextStyle(fontSize: 20),
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
          ),
          Text(
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            newsData.subtitle ?? "",
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),
        ],
      ),
    );
  }
}

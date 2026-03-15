import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../widgets/news_card.dart';
import '../models/article_model.dart';
import 'news_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  late Future<List<Article>> news;

  @override
  void initState() {
    super.initState();
    news = ApiService().fetchNews();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          "HEADLINES",
          style: TextStyle(
            fontFamily: "RobotoSlab",
            fontSize: 29,
            fontWeight: FontWeight.bold,
            letterSpacing: 4,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),

        body: FutureBuilder<List<Article>>(

          future: news,

          builder: (context, snapshot) {

            // Loading state
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            }

            // Error state
            if (snapshot.hasError) {
              return Center(
                child: Text(
                  "Error: ${snapshot.error}",
                  style: TextStyle(color: Colors.white),
                ),
              );
            }

            // No data
            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(
                child: Text(
                  "No news available",
                  style: TextStyle(color: Colors.white),
                ),
              );
            }

            final articles = snapshot.data!;

            return ListView.builder(
              itemCount: articles.length,
              itemBuilder: (context, index) {

                return NewsCard(
                  article: articles[index],
                  onTap: () {

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            NewsDetailScreen(article: articles[index]),
                      ),
                    );

                  },
                );

              },
            );
          },
        ),
    );
  }
}
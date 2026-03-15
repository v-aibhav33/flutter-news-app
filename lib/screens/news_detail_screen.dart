import 'package:flutter/material.dart';
import '../models/article_model.dart';
import 'package:cached_network_image/cached_network_image.dart';

class NewsDetailScreen extends StatelessWidget {

  final Article article;

  const NewsDetailScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.black,

      body: Stack(
        children: [

          /// IMAGE (full screen)
          CachedNetworkImage(
            imageUrl: article.imageUrl,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),

          /// GRADIENT OVERLAY
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.black.withOpacity(0.9),
                  Colors.transparent,
                ],
              ),
            ),
          ),

          /// BACK BUTTON (42dp)
          Positioned(
            top: 42,
            left: 16,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),

          /// TEXT CONTENT
          Positioned(
            bottom: 32,
            left: 24,
            right: 24,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// TITLE
                Text(
                  article.title,
                  style: const TextStyle(
                    fontFamily: "RobotoSlab",
                    fontWeight: FontWeight.bold,
                    fontSize: 29,
                    color: Color(0xfff2f2f2),
                  ),
                ),

                const SizedBox(height: 64),

                /// SOURCE + DATE
                Row(
                  children: [

                    Container(
                      width: 3,
                      height: 16,
                      color: Colors.red,
                    ),

                    const SizedBox(width: 8),

                    Text(
                      article.source,
                      style: const TextStyle(
                        fontFamily: "RobotoSlab",
                        fontSize: 20,
                        color: Color(0xfff2f2f2),
                      ),
                    ),

                    const Spacer(),

                    Text(
                      article.date.substring(0,10),
                      style: const TextStyle(
                        fontFamily: "RobotoSlab",
                        fontSize: 20,
                        color: Color(0xfff2f2f2),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                /// DESCRIPTION
                Text(
                  article.description,
                  style: const TextStyle(
                    fontFamily: "RobotoSlab",
                    fontSize: 14,
                    color: Color(0xffbababa),
                  ),
                ),
              ],
            )
            ),
        ],
      ),
    );
  }
}
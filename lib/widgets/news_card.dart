import 'package:flutter/material.dart';
import '../models/article_model.dart';
import 'package:cached_network_image/cached_network_image.dart';

class NewsCard extends StatelessWidget {

  final Article article;
  final VoidCallback onTap;

  const NewsCard({
    super.key,
    required this.article,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      onTap: onTap,

      child: Container(

        /// card margin (16dp horizontal, 12dp vertical)
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),

        height: 200,

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),

          /// card shadow
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.4),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),

        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),

          child: Stack(
            children: [

              /// background image
              CachedNetworkImage(
                imageUrl: article.imageUrl,
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
              ),

              /// stronger gradient
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withOpacity(0.95),
                      Colors.black.withOpacity(0.6),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),

              /// text content
              Positioned(
                left: 16,
                right: 16,
                bottom: 16,

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    /// title
                    Text(
                      article.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,

                      style: const TextStyle(
                        fontFamily: "RobotoSlab",
                        fontSize: 20,
                        color: Color(0xfff2f2f2),
                      ),
                    ),

                    const SizedBox(height: 6),

                    /// source + date
                    Row(
                      children: [

                        Container(
                          width: 3,
                          height: 12,
                          color: Colors.red,
                        ),

                        const SizedBox(width: 6),

                        Text(
                          article.source,
                          style: const TextStyle(
                            fontFamily: "RobotoSlab",
                            fontSize: 12,
                            color: Color(0xffbababa),
                          ),
                        ),

                        const SizedBox(width: 12),

                        Text(
                          article.date.substring(0,10),
                          style: const TextStyle(
                            fontFamily: "RobotoSlab",
                            fontSize: 12,
                            color: Color(0xffbababa),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
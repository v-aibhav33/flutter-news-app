
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article_model.dart';
import '../database/db_helper.dart';

class ApiService {

final DBHelper dbHelper = DBHelper();

final String url =
"https://newsapi.org/v2/top-headlines?country=us&apiKey=8f497926d2a6436cad288da2b263ab50";

Future<List<Article>> fetchNews() async {

try {

final response = await http.get(Uri.parse(url));

if (response.statusCode == 200) {

final data = json.decode(response.body);

List articles = data['articles'];

List<Article> news =
articles.map((e) => Article.fromJson(e)).toList();

/// Save to database
await dbHelper.insertArticles(news);

return news;

}

else {
throw Exception();
}

} catch (e) {

/// Load from SQLite if API fails
return await dbHelper.getArticles();

}
}
}
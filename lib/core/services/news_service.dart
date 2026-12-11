import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../features/news/data/news_db.dart';

class NewsService{
    //temp flask backend address
    static const String baseUrl = 'https://as3ifni.onrender.com';

    //fetch news form flask
    Future<List<dynamic>> getNews() async{
        final response = await http.get(
            Uri.parse('$baseUrl/news.get'),
        );

        if(response.statusCode == 200){
                //success
            final decoded = jsonDecode(response.body) as Map<String, dynamic>;
            final newsList = decoded['news'] as List<dynamic>;
            //Save fetched articles in localdb
            await NewsDB.instance.saveNews(newsList);
            return newsList;

        }else{
            throw Exception('Failed to load news');
        }
    }

}
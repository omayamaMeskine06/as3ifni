import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/models/news_item.dart';
import '../data/news_api.dart';

class NewsCubit extends Cubit<Map<String, dynamic>> {
  NewsCubit()
      : super({'status': 'loading', 'data': <NewsItem>[], 'message': ''}) {
    load();
  }

  List<NewsItem> get news => List<NewsItem>.from(state['data'] as List);

  Future<void> load() async {
    if (state['status'] != 'done') {
      emit({'status': 'loading', 'data': <NewsItem>[], 'message': ''});
    }
    try {
      final list = await getNews();
      emit({'status': 'done', 'data': list, 'message': ''});
    } catch (_) {
      emit({'status': 'error', 'data': <NewsItem>[], 'message': ''});
    }
  }
}
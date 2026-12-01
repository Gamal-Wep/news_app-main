import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/services/search_services.dart';

class SreachProvider extends ChangeNotifier {
  static Articles? sreachresult;
  static Future<Articles?> serch({required String q}) async {
    try {
      sreachresult = await SearchServices.Serch(q);
      return sreachresult;
    } catch (error) {
      throw Exception('$error');
    }
  }
}

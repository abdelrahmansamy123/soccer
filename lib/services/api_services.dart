import 'dart:convert';

import 'package:http/http.dart';
import 'package:soccer/model/model.dart';

class ApiServices {
  static const headers = {
    'x-apisports-key': '210e082b37071cc9dc5d1d5b957a2f64',
  };

  Future<List<SoccerMatch>> getAllMatch() async {
    final apiUrl = Uri.parse(
      'https://v3.football.api-sports.io/fixtures?live=all',
    );

    Response response = await get(apiUrl, headers: headers);

    try {
      if (response.statusCode == 200) {
        var body = jsonDecode(response.body);
        List<dynamic> matchList = body['response'];
        print(body);
        List<SoccerMatch> matches = matchList
            .map((dynamic item) => SoccerMatch.fromJson(item))
            .toList();
        return matches;
      }
      throw Exception('Failed data  ${response.statusCode}');
    } catch (e) {
      throw Exception("Failed data  $e");
    }
  }
}

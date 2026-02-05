import 'dart:convert';

import 'game.dart';

class NowPlayingResponse {

  List<Game> result;

  NowPlayingResponse({ required this.result });

  factory NowPlayingResponse.fromJson(String str) {

    final List decodedData = json.decode(str);
    final List<Game> games = decodedData.map((item) => Game.fromMap(item)).toList();
    return NowPlayingResponse(result: games);
  }
}
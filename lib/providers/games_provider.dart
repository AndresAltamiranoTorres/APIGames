import 'package:flutter/material.dart';
import 'dart:convert' as convert;
import 'package:http/http.dart' as http;
import 'package:movies_app/models/models.dart';

class GamesProvider extends ChangeNotifier{

String _host = 'www.freetogame.com';
String _path = '/api/games';

List<Game> onDisplayGames = [];

GamesProvider(){
  print('Games Provider inicializat');
  this.getOnDisplayGames();
}


getGamesByCategory(String category) async{
  final url = Uri.https(_host,_path,
    {
      'category': category,
    },
  );

  final result = await http.get(url);
  final response = NowPlayingResponse.fromJson(result.body);
  return response.result;

}

getOnDisplayGames() async {
print('getOnDisplayGame');
print('Juegos cargados: ${onDisplayGames.length}');
var url = Uri.https(_host, _path);

final result = await http.get(url);

final nowPlayingResponse = NowPlayingResponse.fromJson(result.body);

onDisplayGames = nowPlayingResponse.result;

notifyListeners();

}


}
import 'package:flutter/material.dart';
import 'package:movies_app/models/game.dart';
import 'package:movies_app/providers/games_provider.dart';
import 'package:movies_app/widgets/widgets.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    final gamesProvider = Provider.of<GamesProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo de Juegos'),
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search_outlined),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            //Swiper principal
            CardSwiper(games: gamesProvider.onDisplayGames),

            //Categoría Shooter
            FutureBuilder(
              future: gamesProvider.getGamesByCategory('shooter'),
              builder: (_, AsyncSnapshot<List<Game>> snapshot) {

                if (!snapshot.hasData) {
                  return const SizedBox(
                    height: 270,
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                }

                return GameSlider(
                  title: 'Shooters',
                  games: snapshot.data!,
                );
              },
            ),

            //Categoría MMORPG
            FutureBuilder(
              future: gamesProvider.getGamesByCategory('mmorpg'),
              builder: (_, AsyncSnapshot<List<Game>> snapshot) {

                if (!snapshot.hasData) {
                  return const SizedBox(
                    height: 270,
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                }

                return GameSlider(
                  title: 'MMORPG',
                  games: snapshot.data!,
                );
              },
            ),

          //Categoría Zombie
            FutureBuilder(
              future: gamesProvider.getGamesByCategory('zombie'),
              builder: (_, AsyncSnapshot<List<Game>> snapshot) {

                if (!snapshot.hasData) {
                  return const SizedBox(
                    height: 270,
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                }

                return GameSlider(
                  title: 'Zombie',
                  games: snapshot.data!,
                );
              },
            ),

          ],
        ),
      ),
    );
  }
}
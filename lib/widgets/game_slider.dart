import 'package:flutter/material.dart';
import 'package:movies_app/models/game.dart';

class GameSlider extends StatelessWidget {

  final List<Game> games;
  final String title;

  const GameSlider({
    Key? key,
    required this.games,
    required this.title,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {

    if (games.isEmpty) {
      return const SizedBox(
        height: 270,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    return SizedBox(
      width: double.infinity,
      height: 270,

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 5),

          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: games.length,
              itemBuilder: (_, int index) =>
                  _GamePoster(game: games[index]),
            ),
          )
        ],
      ),
    );
  }
}

class _GamePoster extends StatelessWidget {

  final Game game;

  const _GamePoster({
    Key? key,
    required this.game,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return Container(
      width: 130,
      margin: const EdgeInsets.symmetric(horizontal: 10),

      child: Column(
        children: [

          GestureDetector(
            onTap: () => Navigator.pushNamed(
              context,
              'details',
              arguments: game,
            ),

            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),

              child: FadeInImage(
                placeholder:
                    const AssetImage('assets/no-image.jpg'),
                image: NetworkImage(game.fullThumbnail),
                width: 130,
                height: 190,
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(height: 5),

          Text(
            game.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          )
        ],
      ),
    );
  }
}
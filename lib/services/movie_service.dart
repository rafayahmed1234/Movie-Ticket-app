import 'package:movie_ticket_app/models/movie_model.dart';

class MovieService {
  static final List<Movie> movies = [
    Movie(
      id: 'black-adam',
      title: 'Black Adam',
      duration: '2hr 30min',
      rating: '8.7/10',
      votes: '193k votes',
      description:
          'Nearly 5,000 years after he was bestowed with the almighty powers of the ancient gods—and imprisoned just as quickly—Black Adam is freed from his earthly tomb, ready to unleash his unique form of justice on the modern world.',
      posterImage: 'movie-detail-card1.png',
      detailImage: 'assets/images/movie-detail-card1.png',
      genres: ['Action', 'Adventure', 'Fantasy'],
      cast: [
        Cast(
          name: 'Dwayne Johnson',
          character: 'Black Adam',
          image: 'assets/images/cast1.png',
        ),
        Cast(
          name: 'Pierce Brosnan',
          character: 'as Dr. Fate',
          image: 'assets/images/cast2.png',
        ),
        Cast(
          name: 'Sarah Shahi',
          character: 'as Adrianna Tomaz',
          image: 'assets/images/cast3.png',
        ),
        Cast(
          name: 'Noah Centineo',
          character: 'as Atom Smasher',
          image: 'assets/images/cast4.png',
        ),
        Cast(
          name: 'Marwan Kenzari',
          character: 'as King Ahk-Ton',
          image: 'assets/images/cast5.png',
        ),
        Cast(
          name: 'Bodhi Sabongui',
          character: 'as Amon Tomaz',
          image: 'assets/images/cast6.png',
        ),
        Cast(
          name: 'Mohammed Amer',
          character: 'Karim',
          image: 'assets/images/cast7.png',
        ),
      ],
    ),
    Movie(
      id: 'black-panther',
      title: 'Black Panther',
      duration: '2hr 41min',
      rating: '8.3/10',
      votes: '210k votes',
      description:
          'Queen Ramonda, Shuri, M\'Baku, Okoye and the Dora Milaje fight to protect their nation from intervening world powers in the wake of King T\'Challa\'s death.',
      posterImage: 'movie-card2.png',
      detailImage: 'assets/images/movie-card2.png',
      genres: ['Action', 'Sci-fi', 'Drama'],
      cast: [
        Cast(
          name: 'Letitia Wright',
          character: 'Shuri',
          image: 'assets/images/cast1.png',
        ),
        Cast(
          name: 'Lupita Nyong\'o',
          character: 'Nakia',
          image: 'assets/images/cast2.png',
        ),
        Cast(
          name: 'Danai Gurira',
          character: 'Okoye',
          image: 'assets/images/cast3.png',
        ),
        Cast(
          name: 'Winston Duke',
          character: 'M\'Baku',
          image: 'assets/images/cast4.png',
        ),
      ],
    ),
    Movie(
      id: 'avengers-infinity-war',
      title: 'Avengers Infinity War',
      duration: '1hr 47min',
      rating: '9.6/10',
      votes: '85k votes',
      description:
          'A pilot finds himself caught in a war zone after he is forced to land his commercial aircraft during a terrible storm.',
      posterImage: 'movie-card3.png',
      detailImage: 'assets/images/movie-card3.png',
      genres: ['Action', 'Thriller'],
      cast: [
        Cast(
          name: 'Gerard Butler',
          character: 'Brodie Torrance',
          image: 'assets/images/cast1.png',
        ),
        Cast(
          name: 'Mike Colter',
          character: 'Louis Gaspare',
          image: 'assets/images/cast2.png',
        ),
        Cast(
          name: 'Yoson An',
          character: 'Samuel Dele',
          image: 'assets/images/cast3.png',
        ),
      ],
    ),
    Movie(
      id: 'spider-man',
      title: 'Spider Man',
      duration: '3hr 1min',
      rating: '9.2/10',
      votes: '450k votes',
      description:
          'After the devastating events of Infinity War, the universe is in ruins. With the help of remaining allies, the Avengers assemble once more in order to restore balance to the universe.',
      posterImage: 'movie-card4.png',
      detailImage: 'assets/images/movie-card4.png',
      genres: ['Action', 'Sci-fi', 'Adventure'],
      cast: [
        Cast(
          name: 'Robert Downey Jr.',
          character: 'Iron Man',
          image: 'assets/images/cast1.png',
        ),
        Cast(
          name: 'Chris Evans',
          character: 'Captain America',
          image: 'assets/images/cast2.png',
        ),
        Cast(
          name: 'Mark Ruffalo',
          character: 'Hulk',
          image: 'assets/images/cast3.png',
        ),
        Cast(
          name: 'Chris Hemsworth',
          character: 'Thor',
          image: 'assets/images/cast4.png',
        ),
      ],
    ),
  ];
}

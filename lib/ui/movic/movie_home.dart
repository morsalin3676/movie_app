import 'package:flutter/material.dart';
import 'package:movic_app/model/movie_model.dart';
import 'package:movic_app/services/api_services.dart';
import 'package:movic_app/ui/movic/componetnt/carosel_salider.dart';
import 'package:movic_app/ui/movic/componetnt/movie_catagori.dart';

class MovieHome extends StatefulWidget {
  const MovieHome({super.key});

  @override
  State<MovieHome> createState() => _MovieHomeState();
}

class _MovieHomeState extends State<MovieHome> {
  ApiServices apiServices = ApiServices();

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              FutureBuilder(
                future: apiServices.getmovie(MovieType.Nowplaying),
                builder: (context, shapshot) {
                  if (shapshot.hasData) {
                    List<Movie_Model> movielist = shapshot.data ?? [];
                    return MovieCaroselSalider(movielist: movielist);
                  }
                  return Center(child: CircularProgressIndicator());
                },
              ),
              SizedBox(height: 10),
              Column(
                children: [
                  Text(
                    " Popular Movie",
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                  SizedBox(height: 7),
                  SizedBox(
                    height: 220,
                    child: MovieCatagori(movieType: MovieType.popular),
                  ),
                  Text("Top Rated Movie",style: TextStyle(fontSize: 20, color: Colors.white),),
                  SizedBox(height: 7),
                  SizedBox(
                    height: 220,
                    child: MovieCatagori(movieType: MovieType.toprated),
                  ),
                  Text("Upcoming Movie",style: TextStyle(fontSize: 20, color: Colors.white),),
                  SizedBox(height: 7),
                  SizedBox(
                    height: 220,
                    child: MovieCatagori(movieType: MovieType.upcoming),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

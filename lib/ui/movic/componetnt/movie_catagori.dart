import 'package:flutter/material.dart';
import 'package:movic_app/model/movie_model.dart';
import 'package:movic_app/services/api_services.dart';
import 'package:movic_app/ui/movic/componetnt/movie_list_item.dart';

class MovieCatagori extends StatefulWidget {
  final MovieType movieType;
  final int movieid;

  const MovieCatagori({super.key, required this.movieType, this.movieid=0 });

  @override
  State<MovieCatagori> createState() => _MovieCatagoriState();
}

class _MovieCatagoriState extends State<MovieCatagori> {
  ApiServices apiServices = ApiServices();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: apiServices.getmovie(widget.movieType, movieId: widget.movieid),
      builder: (context, snapshot){
        if(snapshot.hasData){
          List<Movie_Model> movelist = snapshot.data ?? [];

          return ListView.builder(
            scrollDirection: Axis.horizontal,
              itemCount: movelist.length,
              itemBuilder: (context,index){

                return MovieListItem(movie_model: movelist[index]);

          });
        }
        return Center(child: CircularProgressIndicator(),);
      },
    );
  }
}

import 'package:cached_network_image/cached_network_image.dart'
    show CachedNetworkImage;
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:movic_app/constant/constant.dart';
import 'package:movic_app/model/movie_model.dart';
import 'package:movic_app/ui/movic/movie_details_screen.dart';

class MovieListItem extends StatelessWidget {
  final Movie_Model movie_model;

  const MovieListItem({super.key, required this.movie_model});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        Navigator.push(context,
            MaterialPageRoute(builder: ( context)=>MovieDetailsScreen(movie_model: movie_model)));
      },
      child: Container(
        margin: EdgeInsets.all(7),
        width: 120,
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: CachedNetworkImage(
                height: 150,
                fit: BoxFit.fill,
                imageUrl: kmovieimagesurl + movie_model.posterPath.toString(),
                placeholder: (context, url) => Center(child: CircularProgressIndicator()),
                errorWidget: (context, url, error) => Icon(Icons.error),
              ),
            ),
            SizedBox(height: 4),
            Text(
              movie_model.title.toString(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: Colors.white, fontSize: 12),
            ),
            SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                RatingBarIndicator(
                  itemSize: 12,
                  direction: Axis.horizontal,
                  itemCount: 5,
                  rating: movie_model.voteAverage ?? 0,
                  itemBuilder: (context, index) {
                    return Icon(Icons.star, color: Colors.amber);
                  },
                ),
                SizedBox(width: 7),
                Text(
                  movie_model.voteAverage == null
                      ? " "
                      : movie_model.voteAverage.toString(),
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

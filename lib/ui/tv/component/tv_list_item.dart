import 'package:cached_network_image/cached_network_image.dart'
    show CachedNetworkImage;
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:movic_app/constant/constant.dart';
import 'package:movic_app/model/movie_model.dart';
import 'package:movic_app/model/tv_model.dart';
import 'package:movic_app/ui/tv/tv_details_screen.dart';

class TvListItem extends StatelessWidget {
  final Tv_Model tv_model;

  const TvListItem({super.key, required this.tv_model});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(
            builder: (context) => TvDetailsScreen(tv_model: tv_model)));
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
                imageUrl: kmovieimagesurl + tv_model.posterPath.toString(),
                placeholder: (context, url) =>
                    Center(child: CircularProgressIndicator()),
                errorWidget: (context, url, error) => Icon(Icons.error),
              ),
            ),
            SizedBox(height: 4),
            Text(
              tv_model.originalName.toString(),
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
                  rating: tv_model.voteAverage ?? 0,
                  itemBuilder: (context, index) {
                    return Icon(Icons.star, color: Colors.amber);
                  },
                ),
                SizedBox(width: 7),
                Text(
                  tv_model.voteAverage == null
                      ? " "
                      : tv_model.voteAverage.toString(),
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

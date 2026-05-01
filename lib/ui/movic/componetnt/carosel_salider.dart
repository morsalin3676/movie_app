import 'package:cached_network_image/cached_network_image.dart' show CachedNetworkImage;
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:movic_app/constant/constant.dart';
import 'package:movic_app/model/movie_model.dart';

class MovieCaroselSalider extends StatefulWidget {
  final List<Movie_Model> movielist;

  const MovieCaroselSalider({super.key, required this.movielist});

  @override
  State<MovieCaroselSalider> createState() => _CaroselSaliderState();
}

class _CaroselSaliderState extends State<MovieCaroselSalider> {
  @override
  Widget build(BuildContext context) {
    return CarouselSlider.builder(
        itemCount: widget.movielist.length,
        itemBuilder: ( context, indexIndex, pageviewIndex){

          return ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: CachedNetworkImage(
              width: double.infinity,
              fit: BoxFit.fill,
              imageUrl: kmovieimagesurl + widget.movielist[indexIndex].posterPath.toString(),
              placeholder: (context, url) => Center(child: CircularProgressIndicator()),
              errorWidget: (context, url, error) => Icon(Icons.error),
            ),
          );

        },
        options: CarouselOptions(
          height: 150,
          autoPlay: true,
          enlargeCenterPage: true,
          aspectRatio: 16/9,

        )
    );
  }
}

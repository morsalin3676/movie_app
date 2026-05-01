import 'package:cached_network_image/cached_network_image.dart' show CachedNetworkImage;
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:movic_app/model/tv_model.dart';

import '../../../constant/constant.dart';

class CaroselSalider extends StatefulWidget {
  final List<Tv_Model> tvlist;
  const CaroselSalider({super.key, required this.tvlist});

  @override
  State<CaroselSalider> createState() => _CaroselSaliderState();
}

class _CaroselSaliderState extends State<CaroselSalider> {
  @override
  Widget build(BuildContext context) {
    return CarouselSlider.builder(
        itemCount: widget.tvlist.length,
        itemBuilder: ( context, indexIndex, pageviewIndex){

          return ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: CachedNetworkImage(
              width: double.infinity,
              fit: BoxFit.fill,
              imageUrl: kmovieimagesurl + widget.tvlist[indexIndex].posterPath.toString(),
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

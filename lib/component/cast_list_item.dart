import 'package:cached_network_image/cached_network_image.dart'
    show CachedNetworkImage;
import 'package:flutter/material.dart';
import 'package:movic_app/model/cast_model.dart';

import '../constant/constant.dart';

class CastListItem extends StatelessWidget {
  final Cast_Model cast_model;

  const CastListItem({super.key, required this.cast_model});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        child: Column(
          children: [
            CachedNetworkImage(
              imageBuilder: (context, imageProvider) => Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(100)),
                  image: DecorationImage(
                    image: imageProvider,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              width: 130,
              fit: BoxFit.fill,
              imageUrl: kmovieimagesurl + cast_model.profilePath.toString(),
              placeholder: (context, url) =>
                  Center(child: CircularProgressIndicator()),
              errorWidget: (context, url, error) => Container(
                height: 120,
                width: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(image: AssetImage("assets/image/Image-not-found.png"),fit: BoxFit.fill)
                ),
              ),
            ),
            SizedBox(height: 5),
            Text(
              cast_model.name.toString(),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: TextStyle(color: Colors.white, fontSize: 12),
            ),
            SizedBox(height: 5),
            Text(
              cast_model.knownForDepartment.toString(),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: TextStyle(color: Colors.white, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

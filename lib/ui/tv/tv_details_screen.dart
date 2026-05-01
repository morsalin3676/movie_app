import 'package:cached_network_image/cached_network_image.dart' show CachedNetworkImage;
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart' show RatingBarIndicator;
import 'package:movic_app/model/tv_model.dart';
import 'package:movic_app/services/api_services.dart';
import 'package:movic_app/ui/tv/component/tv_caragori.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../component/cast_view.dart';
import '../../constant/constant.dart';
import '../../model/video_model.dart';
import '../movic/componetnt/movie_catagori.dart';

class TvDetailsScreen extends StatelessWidget {
  final Tv_Model tv_model;

  const TvDetailsScreen({super.key, required this.tv_model});



  @override
  Widget build(BuildContext context) {
    ApiServices apiServices = ApiServices();
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(tv_model.name.toString())  ,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                  alignment: Alignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: CachedNetworkImage(
                        width: double.infinity,
                        height: 220,
                        fit: BoxFit.fill,
                        imageUrl: kmovieimagesurl + tv_model.backdropPath.toString(),
                        placeholder: (context, url) => Center(child: CircularProgressIndicator()),
                        errorWidget: (context, url, error) => Icon(Icons.error),
                      ),
                    ),

                    FutureBuilder(
                        future: apiServices.getVideos(tv_model.id ?? 0, ProgramType.movie),
                        builder: (context , snapshot){

                          if(snapshot.hasData){
                            List<Videos_model> videos = snapshot.data ?? [];
                            if(videos.isNotEmpty){
                              return CircleAvatar(
                                child: IconButton(onPressed: ()async{

                                  if(!await launchUrl(Uri.parse('https://www.youtube.com/embed/${videos[0].key}'))){
                                    throw  Exception("could not videos");
                                  }

                                }, icon: Icon(Icons.play_circle)),
                              );
                            }
                          }
                          return SizedBox();
                        }
                    )

                  ]),
              SizedBox(height: 10,),
              Text(
                tv_model.originalName.toString(),
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              SizedBox(height: 4),
              Row(
                children: [
                  Row(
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
                      SizedBox(width: 15),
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
                  Spacer(),
                  Text(
                    "ReleaseDate:- " + tv_model.firstAirDate.toString(),
                    style: TextStyle(
                        fontSize: 12,
                        color: Colors.white
                    ),
                  ),
                ],
              ),
              SizedBox(height: 6,),
              Text(
                tv_model.overview.toString(),
                style: TextStyle(
                    fontSize: 17,
                    color: Colors.white
                ),
              ),
              SizedBox(height: 10),
              Text("Cast", style: TextStyle(
                  fontSize: 17,
                  color: Colors.white
              ),),
              SizedBox(height: 10,),
              SizedBox(
                  height: 200,
                  child: CastView(id: tv_model.id ?? 0, programType: ProgramType.tv,)),
              SizedBox(height: 10),
              Text("Smiler Tv Program", style: TextStyle(
                  fontSize: 17,
                  color: Colors.white
              ),),
              SizedBox(
                height: 220,
                child: TvCaragori(tvType: TvType.similar ,tvId: tv_model.id ?? 0,),
              ),

            ],
          ),
        ),
      ),
    );
  }
}

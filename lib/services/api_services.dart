
import 'dart:convert';

import 'package:http/http.dart';
import 'package:movic_app/constant/constant.dart';
import 'package:movic_app/model/cast_model.dart';
import 'package:movic_app/model/movie_model.dart';
import 'package:movic_app/model/tv_model.dart';
import 'package:movic_app/model/video_model.dart';

enum MovieType { Nowplaying, popular, upcoming, toprated ,similar}

enum TvType { popular,airing_today,on_the_air, top_rated,similar}

enum ProgramType { tv, movie}

class ApiServices{

  // get movie data
  Future<List<Movie_Model>> getmovie(MovieType type, {int movieId = 0})async{

    String url = "";

    if(type == MovieType.Nowplaying){
      url = kmovieDBurl + know_playing;
    } else if(type == MovieType.popular){
      url = kmovieDBurl + kpopular;
    } else if(type == MovieType.upcoming){
      url = kmovieDBurl + kupcoming;
    } else if(type == MovieType.toprated){
      url = kmovieDBurl + ktop_rated;
    }else if(type == MovieType.similar){
      url = kmovieDBurl + movieId.toString() + Ksimilar;
    }

    try{
      
      Response response = await get(Uri.parse(url + "?api_key=0fe80802ac7eb2406bf69b2144f662c5"));

      if(response.statusCode == 200){

        Map<String, dynamic> json = jsonDecode(response.body);
        List<dynamic> body = json["results"];
        List<Movie_Model> movielist = body.map((item)=>Movie_Model.fromJson(item)).toList();
        return movielist ;


      }else{
        throw "no movie found";
      }

    }catch(e){
      throw e.toString();
    }

  }


  // get Tv data
  Future<List<Tv_Model>> getTv(TvType type,{int TvId = 0})async{

    String url = "";

    if(type == TvType.popular){
      url = TvDBurl + Kpopular;
    } else if(type == TvType.on_the_air){
      url = TvDBurl + kon_the_air;
    } else if(type == TvType.airing_today){
      url = TvDBurl + kairing_today;
    } else if(type == TvType.top_rated){
      url = TvDBurl + ktoprated;
    }else if(type == TvType.similar){
      url = TvDBurl + TvId.toString() + Ksimilar;
    }

    try{

      Response response = await get(Uri.parse(url + "?api_key=0fe80802ac7eb2406bf69b2144f662c5"));

      if(response.statusCode == 200){

        Map<String, dynamic> json = jsonDecode(response.body);
        List<dynamic> body = json["results"];
        List<Tv_Model> tvlist = body.map((item)=>Tv_Model.fromJson(item)).toList();
        return tvlist ;


      }else{
        throw "no tv found";
      }

    }catch(e){
      throw e.toString();
    }

  }

  // get video tv and movie
  Future<List<Videos_model>> getVideos(int id , ProgramType type)async{

    String url = "";

    if(type == ProgramType.tv){
      url = TvDBurl + id.toString() + kVideo;
    } else if(type == ProgramType.movie){
      url = kmovieDBurl + id.toString() + kVideo;
    }

    try{

      Response response = await get(Uri.parse(url + "?api_key=0fe80802ac7eb2406bf69b2144f662c5"));

      if(response.statusCode == 200){

        Map<String, dynamic> json = jsonDecode(response.body);
        List<dynamic> body = json["results"];
        List<Videos_model> videolist = body.map((item)=>Videos_model.fromJson(item)).toList();
        return videolist ;


      }else{
        throw "no video found";
      }

    }catch(e){
      throw e.toString();
    }

  }

  // get Cast tv and movie
  Future<List<Cast_Model>> getCast(int id , ProgramType type)async{

    String url = "";

    if(type == ProgramType.tv){
      url = TvDBurl + id.toString() + kcredits;
    } else if(type == ProgramType.movie){
      url = kmovieDBurl + id.toString() + kcredits;
    }

    try{

      Response response = await get(Uri.parse(url + "?api_key=0fe80802ac7eb2406bf69b2144f662c5"));

      if(response.statusCode == 200){

        Map<String, dynamic> json = jsonDecode(response.body);
        List<dynamic> body = json["cast"];
        List<Cast_Model> castlist = body.map((item)=>Cast_Model.fromJson(item)).toList();
        return castlist ;


      }else{
        throw "no cast found";
      }

    }catch(e){
      throw e.toString();
    }

  }

}
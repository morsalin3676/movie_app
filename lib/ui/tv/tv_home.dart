import 'package:flutter/material.dart';
import 'package:movic_app/model/tv_model.dart';
import 'package:movic_app/services/api_services.dart';
import 'package:movic_app/ui/tv/component/carosel_salider.dart';
import 'package:movic_app/ui/tv/component/tv_caragori.dart';

class TvHome extends StatefulWidget {
  const TvHome({super.key});

  @override
  State<TvHome> createState() => _TvHomeState();
}

class _TvHomeState extends State<TvHome> {

  ApiServices apiServices = ApiServices();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              FutureBuilder(
                future: apiServices.getTv(TvType.top_rated),
                builder: (context, shapshot) {
                  if (shapshot.hasData) {
                    List<Tv_Model> Tvlist = shapshot.data ?? [];
                    return CaroselSalider(tvlist: Tvlist);
                  }
                  return Center(child: CircularProgressIndicator());
                },
              ),
              SizedBox(height: 10,),
               Column(
                    children: [
                      Text(
                        " Top Rated",
                        style: TextStyle(fontSize: 20, color: Colors.white),
                      ),
                      SizedBox(height: 7),
                      SizedBox(
                        height: 220,
                        child: TvCaragori(tvType: TvType.top_rated,),
                      ),
                      Text("Airing Today",style: TextStyle(fontSize: 20, color: Colors.white),),
                      SizedBox(height: 7),
                      SizedBox(
                        height: 220,
                        child: TvCaragori(tvType: TvType.airing_today,),
                      ),
                      Text("On The Air",style: TextStyle(fontSize: 20, color: Colors.white),),
                      SizedBox(height: 7),
                      SizedBox(
                        height: 220,
                        child: TvCaragori( tvType: TvType.on_the_air,),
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

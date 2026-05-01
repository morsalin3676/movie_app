import 'package:flutter/material.dart';
import 'package:movic_app/model/tv_model.dart';
import 'package:movic_app/services/api_services.dart';
import 'package:movic_app/ui/tv/component/tv_list_item.dart';

class TvCaragori extends StatefulWidget {
  final TvType tvType;
  final int tvId;
  const TvCaragori({super.key,  required this.tvType,  this.tvId=0});

  @override
  State<TvCaragori> createState() => _tvCatagoriState();
}

class _tvCatagoriState extends State<TvCaragori> {
  ApiServices apiServices = ApiServices();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: apiServices.getTv(widget.tvType, TvId: widget.tvId),
      builder: (context, snapshot){
        if(snapshot.hasData){
          List<Tv_Model> tvlist = snapshot.data ?? [];

          return ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: tvlist.length,
              itemBuilder: (context,index){

                return TvListItem(tv_model: tvlist[index]);

              });
        }
        return Center(child: CircularProgressIndicator(),);
      },
    );
  }
}
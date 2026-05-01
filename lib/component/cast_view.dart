import 'package:flutter/material.dart';
import 'package:movic_app/component/cast_list_item.dart';
import 'package:movic_app/model/cast_model.dart';
import 'package:movic_app/services/api_services.dart';

class CastView extends StatefulWidget {
  final int id;
  final ProgramType programType;
  const CastView({super.key, required this.id, required this.programType, });

  @override
  State<CastView> createState() => _CastViewState();
}

class _CastViewState extends State<CastView> {
  ApiServices apiServices = ApiServices();
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future:apiServices.getCast(widget.id, widget.programType) ,
        builder: (context , snapshot){

        if(snapshot.hasData){
          List<Cast_Model> castlist = snapshot.data ?? [];
          return ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: castlist.length,
              itemBuilder: (context, index){
            return CastListItem(cast_model: castlist[index]);
          });
        }
        return Center(child: CircularProgressIndicator(),);
        }
        );
  }
}

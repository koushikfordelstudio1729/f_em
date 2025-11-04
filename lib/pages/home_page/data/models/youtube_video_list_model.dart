import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/home_page/domain/entities/know_more_entity.dart';
import 'package:intl/intl.dart';

class YoutubeVideoListModel {

  final int? id;
  final String? description; 
  final String? link; 
  final String? date;

  YoutubeVideoListModel({required this.id, required this.description, required this.link, required this.date}); 

  factory YoutubeVideoListModel.fromJson(Map<String,dynamic> json)
  {
    
      return YoutubeVideoListModel(

        id: Utils.getValue<int>(json, 'id'),
        description: Utils.getValue<String>(json, 'description'),
        link: Utils.getValue<String>(json, 'link'),
        date: Utils.getValue<String>(json, 'createdDate'),
        );
  }
  KnowMoreEntity toEntity()
  {

  final dateTime = DateTime.parse(date!);
   String formattedDate = DateFormat('MMM dd, yyyy').format(dateTime);

    
    return KnowMoreEntity(id: id??0, description: description??'', link: link??'', date: formattedDate??'');
  }


}
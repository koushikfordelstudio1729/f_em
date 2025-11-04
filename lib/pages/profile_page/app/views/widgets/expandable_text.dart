import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:flutter/material.dart';

import '../../../../../commons/constants/app_colors.dart';

class ExpandableText extends StatefulWidget{
  final String text;
  final TextStyle? style;

  const ExpandableText({
    super.key,
    required this.text,
    this.style,
  });
  @override
  _ExpandableTextState createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<ExpandableText>{
  bool isExpanded = false;
  @override
  Widget build(BuildContext context){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
          B3Regular(text: widget.text, maxLines: isExpanded ? null : 2, overflow: isExpanded ? TextOverflow.visible: TextOverflow.ellipsis,),
          GestureDetector(onTap: (){
            setState(() {
              isExpanded = !isExpanded;
            });
          },
          child: Padding(padding: const EdgeInsets.only(top: 4.0),
          child: B3Bold(text: isExpanded ? 'Show less' : 'Show more', color: AppColors.brandPrimary500),
          ))
      ],);
  }
}


import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/base64_viewer.dart';
import 'package:flutter/material.dart';

class Base64ViewerScreen extends StatelessWidget{
  final String title;
  final String base64Content;

  const Base64ViewerScreen({super.key, 
     
    required this.title,
    required this.base64Content,
  });

@override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: H3Medium(text: title),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Base64Viewer(
            base64String: base64Content,
            width: MediaQuery.of(context).size.width * 0.9,
          ),
        ),
      ),
    );
  }

}
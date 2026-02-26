
import 'dart:io';

import 'package:dichvucapnuoc/controls/survey_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';
import 'dart:math';
import 'dart:typed_data';
import 'package:webview_flutter/webview_flutter.dart';
import 'dart:ui' as ui;





class CardviewGis extends StatefulWidget {
  const CardviewGis({super.key});

  @override
  State<CardviewGis> createState() => _CardviewGisState();
}

class _CardviewGisState extends State<CardviewGis> {
  SurveyController surveyCtl = Get.find();
   final WebViewController controller = WebViewController()
   ..setJavaScriptMode(JavaScriptMode.unrestricted)
   ..loadRequest(Uri.parse('https://gisapi.giadinhwater.vn/gdw/gmdhnmap'));

   ScreenshotController screenshotController = ScreenshotController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
        children: [
          Screenshot(
            controller: screenshotController,
            child: Container(

                decoration: BoxDecoration(
                  border: Border.all(color: Colors.blueAccent, width: 5.0),

                ),
                child: Stack(
                  children: [
                    WebViewWidget(

                      controller: controller,
                    ),
                  ],
                )),
          ),

        ],

                ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: new FloatingActionButton(
          elevation: 0.0,
          child: new Icon(Icons.picture_in_picture),
          backgroundColor: Colors.black12,
          onPressed: (){
            screenshotController
                .capture(delay: Duration(milliseconds: 10))
                .then((capturedImage) async {
               /*
              final buffer = await ui.ImmutableBuffer.fromUint8List(capturedImage!);

              final descriptor = await ui.ImageDescriptor.encoded(buffer);
              final file =  await saveImageToFile(capturedImage!);
              final imageWidth = descriptor.width;
              final imageHeight = descriptor.height;
               surveyCtl.fileImageGis.value = file;
                */
              //surveyCtl.capturedImageGis.value = capturedImage!;
            //  surveyCtl.saveImageToFile(capturedImage!);


                  Navigator.pop(context);

             // ShowCapturedWidget(context, capturedImage!);
            }).catchError((onError) {
              print(onError);
            });
          }
      ),
    );
  }

  Future<File> saveImageToFile(Uint8List imageBytes) async {
    final directory = await getApplicationDocumentsDirectory();

     var filePath = '${directory.path}/gis.png';
     /*
    if(surveyCtl.fileImageGis.value.path == filePath){
      File('${directory.path}/gis.png').delete();
       filePath = '${directory.path}/gis1.png';
    }else{
      File('${directory.path}/gis1.png').delete();

    }
    */

    final file = File(filePath);
    await file.writeAsBytes(imageBytes);

    return file;
  }
   Future<dynamic> ShowCapturedWidget(
       BuildContext context, Uint8List capturedImage) {
     return showDialog(
       useSafeArea: false,
       context: context,
       builder: (context) => Scaffold(
         appBar: AppBar(
           title: Text("Captured widget screenshot"),
         ),
         body: Center(child: Image.memory(capturedImage)),
       ),
     );
   }


}


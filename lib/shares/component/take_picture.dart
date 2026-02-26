
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
class TakePictureComponent extends StatefulWidget {
  final ValueChanged<File> onChanged;
  const TakePictureComponent({ required this.onChanged, super.key});
  

  @override
  State<TakePictureComponent> createState() => _TakePictureComponentState();
}

class _TakePictureComponentState extends State<TakePictureComponent> {
  File? fileimage;
  Future getImage( ImageSource source) async {
    final image = await ImagePicker().pickImage(source: source);
    if (image != null) {
      final imageTemporary = File(image.path);
      setState(() {
        fileimage = imageTemporary;
        widget.onChanged(fileimage!);
      });
    } else {
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        color: Colors.amber[50],
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            fileimage != null
                ? Image.file(
                    fileimage!,
                    fit: BoxFit.fitWidth,
                    height: 300,
                  )
                : Container(
                  height: 300,
                  decoration: BoxDecoration(
                    border: Border.all(width: 1)
                  ),
                ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                 ElevatedButton(
                    onPressed: ()=>getImage(ImageSource.camera),
                    child: const Text("Take Picture")),
                ElevatedButton(
                    onPressed: ()=>getImage(ImageSource.gallery),
                    child: const Text("Get Picture"))
              ],
            )
          ],
        ),
      ),
    );
  }
}

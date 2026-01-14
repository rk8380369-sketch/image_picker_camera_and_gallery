import 'dart:io';
import 'package:flutter/material.dart';
import 'package:pick_image_app/image_picker_controller.dart';

class ImagePickerScreen extends StatefulWidget {
  const ImagePickerScreen({super.key});

  @override
  State<ImagePickerScreen> createState() => _ImagePickerScreenState();
}

class _ImagePickerScreenState extends State<ImagePickerScreen> {
  ImagePickerController imagePickerController=ImagePickerController();
 List<File?>? _files;
  @override
  Widget build(BuildContext context) {

    return SafeArea(
      child: Scaffold(
        body: _files==null ? Text("no image select") : ListView.builder(
          itemCount: _files?.length,
          itemBuilder: (BuildContext context, int index) {
            return Image.file(File(_files![index]!.path),width: 200,height: 200,);

        },),floatingActionButton: FloatingActionButton(onPressed: ()async{
        final files=await imagePickerController.selectMultipleImage();
          if(files.isNotEmpty){
            setState(() {
              _files=files;
            });
          }
      },child: Text("Multiple Image Choose"),),
      ),
    );
  }
}

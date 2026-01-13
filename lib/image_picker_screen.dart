import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pick_image_app/image_picker_controller.dart';

class ImagePickerScreen extends StatefulWidget {
  const ImagePickerScreen({super.key});

  @override
  State<ImagePickerScreen> createState() => _ImagePickerScreenState();
}

class _ImagePickerScreenState extends State<ImagePickerScreen> {
  ImagePickerController imagePickerController=ImagePickerController();
  File? _image;
  @override
  Widget build(BuildContext context) {

    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            SizedBox(height: 100,),
            _image==null ? Text("Image is Null") : Image.file(_image!,width: 300,height: 200,),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: ()async{
              final image=await imagePickerController.pickImageFromCamera();
              if(image!=null){
                setState(() {
                 _image=image;
                });
              }

            }, child: Text("Pick Image From Camera")),
            ElevatedButton(onPressed: ()async{
              final image=await imagePickerController.pickImageFromGallery();
              if(image!=null){
                setState(() {

                  _image=image;
                });
              }
            }, child: Text("Pick Image From Gallery")),

            ElevatedButton(onPressed: ()async{

              final image=await imagePickerController.pickImageCameraOrGallery(ImageSource.camera);
              if(image!=null){
                setState(() {
                  _image=image;
                });
              }
            }, child: Text("Pick Image"))
          ],
        ),
      ),
    );
  }
}

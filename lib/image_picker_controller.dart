import 'dart:io';
import 'dart:math';
import 'package:image_picker/image_picker.dart';
/// File Native Dart
class ImagePickerController{

  ImagePicker imagePicker=ImagePicker();


Future<File?> pickImageFromCamera()async{
   XFile? pick= await imagePicker.pickImage(source: ImageSource.camera,);
  if(pick!=null){
    return File(pick.path);}

    else{
      return null;
  }
}
/// Pick Image From Gallery
Future<File?> pickImageFromGallery()async{
  XFile? pick=await imagePicker.pickImage(source: ImageSource.gallery);
  if(pick!=null){
    return File(pick.path);
  }
else{
    return null;
  }
}


/// Choose Image from Camera Or Gallery
Future<File?> pickImageCameraOrGallery(ImageSource image)async{
  XFile? pick=await imagePicker.pickImage(source:image);

  if(pick!=null){
    return File(pick.path);
  }
  else{
    return null;
  }
}
/// Multiple Images

  Future<List<File?>>  selectMultipleImage()async{
      List<File?> files=[];
  List<XFile?> pick=await imagePicker.pickMultiImage();
    for(int i=0;i<pick.length;i++){
   files.add(File(pick[i]!.path));
     }
  if(pick.isNotEmpty){
    return files;
  }
  else{
    return [];
  }
          }


}
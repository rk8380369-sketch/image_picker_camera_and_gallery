import 'dart:io';

import 'package:image_picker/image_picker.dart';

class ImagePickerController{

  ImagePicker imagePicker=ImagePicker();

  // Pick Image from Camera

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
  ///
Future<File?> pickImageCameraOrGallery(ImageSource image)async{
  XFile? pick=await imagePicker.pickImage(source:image);
  if(pick!=null){
    return File(pick.path);
  }
  else{
    return null;
  }
}


}
import 'dart:io';
import 'package:flutter/widgets.dart';

ImageProvider? loadLocalAvatarImage(String path) {
  final file = File(path);
  if (file.existsSync()) {
    return FileImage(file);
  }
  return null;
}

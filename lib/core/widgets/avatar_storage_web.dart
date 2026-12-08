import 'dart:convert';
import 'package:image_picker/image_picker.dart';

Future<String> savePickedAvatar(XFile picked) async {
  final bytes = await picked.readAsBytes();
  final lowerName = picked.name.toLowerCase();
  final mime = lowerName.endsWith('.png')
      ? 'image/png'
      : lowerName.endsWith('.webp')
          ? 'image/webp'
          : 'image/jpeg';
  return 'data:$mime;base64,${base64Encode(bytes)}';
}

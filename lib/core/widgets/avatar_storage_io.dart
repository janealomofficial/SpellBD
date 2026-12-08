import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

Future<String> savePickedAvatar(XFile picked) async {
  final docsDir = await getApplicationDocumentsDirectory();
  final avatarsDir = Directory(p.join(docsDir.path, 'avatars'));
  if (!avatarsDir.existsSync()) {
    avatarsDir.createSync(recursive: true);
  }

  final ext = p.extension(picked.path).isNotEmpty
      ? p.extension(picked.path)
      : '.jpg';
  final fileName = 'avatar_${DateTime.now().millisecondsSinceEpoch}$ext';
  final destFile = File(p.join(avatarsDir.path, fileName));
  await File(picked.path).copy(destFile.path);
  return destFile.path;
}

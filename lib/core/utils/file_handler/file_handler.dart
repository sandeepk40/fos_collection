import "dart:io";
import "package:path/path.dart";

import "file_system.dart";

class FileHandler {
  final FileSystem fileSystem;

  FileHandler({required this.fileSystem});

  Future<String> copyToDocumentsFolder(
      String temporaryFilePath, String folderPath) async {
    Directory documentsDir = await fileSystem.getDocumentsDirectory();
    String documentsPath = join(documentsDir.path, folderPath);
    await fileSystem.createDirectoryIfNotExist(documentsPath);

    var fileName = basename(temporaryFilePath);
    String destinationFilePath = "$documentsPath/$fileName";

    await fileSystem.copyFile(temporaryFilePath, destinationFilePath);
    return destinationFilePath.replaceFirst("${documentsDir.path}/", "");
  }

  Future<String?> base64StringFromDocumentDir(
      {required String lastFilePath}) async {
    try {
      Directory documentsDir = await fileSystem.getDocumentsDirectory();
      var filePath = "${documentsDir.path}/$lastFilePath";
      String base64Image =
          await fileSystem.base64EncodeFrom(filePath: filePath);
      return base64Image;
    } catch (err) {
      return null;
    }
  }

  // Future<bool> deleteFileFromDocumentDir({required String lastFilePath}) async {
  //   try {
  //     Directory documentsDir = await fileSystem.getDocumentsDirectory();
  //     var filePath = "${documentsDir.path}/$lastFilePath";
  //     File file = File(filePath);
  //     await fileSystem.deleteFile(file);
  //     return true;
  //   } catch (err) {
  //     return false;
  //   }
  // }
}

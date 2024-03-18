import "dart:convert";
import "dart:io";
import "package:path/path.dart" as path;
import "package:uuid/uuid.dart";

import "package:path/path.dart";
import "../../collection_enums.dart";
import "file_system.dart";
import "package:path_provider/path_provider.dart";

class FileHandler {
  final FileSystem fileSystem;

  FileHandler({required this.fileSystem});

  Future<String> copyToDocumentsFolderWithUniqueFileName(
      {required String sourceFilePath, required String folderPath}) async {
    String newFileName = generateUniqueFileName(filePath: sourceFilePath);
    return _copyToDocumentsFolder(
      sourceFilePath: sourceFilePath,
      folderPath: folderPath,
      newFileName: newFileName,
    );
  }

  Future<String> _copyToDocumentsFolder({
    required String sourceFilePath,
    required String folderPath,
    String? newFileName,
  }) async {
    Directory documentsDir = await fileSystem.getDocumentsDirectory();
    String documentsPath = path.join(documentsDir.path, folderPath);
    await fileSystem.createDirectoryIfNotExist(documentsPath);

    var fileName = newFileName ?? path.basename(sourceFilePath);
    String destinationFilePath = "$documentsPath/$fileName";

    await fileSystem.copyFile(sourceFilePath, destinationFilePath);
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

  static String generateUniqueFileName({required String filePath}) {
    String extension = path.extension(filePath);
    String filName = "file_${Uuid().v1()}$extension";
    return filName;
  }

  Future<bool> deleteFileFromDocumentDir({required String lastFilePath}) async {
    try {
      Directory documentsDir = await fileSystem.getDocumentsDirectory();
      var filePath = "${documentsDir.path}/$lastFilePath";
      File file = File(filePath);
      await fileSystem.deleteFile(file);
      return true;
    } catch (err) {
      return false;
    }
  }
}

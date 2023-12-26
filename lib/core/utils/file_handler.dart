import "dart:convert";
import "dart:io";
import "package:path/path.dart";
import "package:path_provider/path_provider.dart";

class FileSystem {
  Future<Directory> getDocumentsDirectory() {
    return getApplicationDocumentsDirectory();
  }

  Future<Directory> createDirectoryIfNotExist(String path) async {
    Directory folder = Directory(path);
    if (!await folder.exists()) {
      folder.createSync(recursive: true);
    }
    return folder;
  }

  Future<File> copyFile(File sourceFile, String newPath) {
    return sourceFile.copy(newPath);
  }

  Future<bool> deleteFile(File sourceFile) async {
    try {
      await sourceFile.delete();
      return true;
    } catch (_) {
      return false;
    }
  }
}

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

    File temporaryFile = File(temporaryFilePath);

    await fileSystem.copyFile(temporaryFile, destinationFilePath);
    return destinationFilePath.replaceFirst("${documentsDir.path}/", "");
  }

  Future<String?> base64StringFromDocumentDir({required String lastFilePath}) async {
    try {
      Directory documentsDir = await fileSystem.getDocumentsDirectory();
      var filePath = "${documentsDir.path}/$lastFilePath";
      File file = File(filePath);
      List<int> imageBytes = await file.readAsBytes();
      String base64Image = base64Encode(imageBytes);
      return base64Image;
    } catch (err) {
      return null;
    }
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

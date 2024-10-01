import "dart:io";
import "dart:convert";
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

  Future<File> copyFile(String sourceFilePath, String newPath) {
    File sourceFile = File(sourceFilePath);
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

  Future<String> base64EncodeFrom({required String filePath}) async {
    File file = File(filePath);
    List<int> imageBytes = await file.readAsBytes();
    return base64Encode(imageBytes);
  }
}

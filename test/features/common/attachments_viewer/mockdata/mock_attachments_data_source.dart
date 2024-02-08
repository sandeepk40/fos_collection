import "dart:io";

import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/utils/file_handler/file_handler.dart";
import "package:mocktail/mocktail.dart";

class MockFileHandlerAttachments extends Mock implements FileHandler {
  @override
  Future<File?> createFileBase64(String base64Data, FileType fileType) async {
    return File("");
  }
}

import "package:network/repository/models/result.dart";

import '../entities/attachment_download_entity.dart';

abstract class AttachmentDownloadRepository {
  Future<Result<AttachmentDownloadEntity>> attachmentDownload(
      String documentVersionId);
}

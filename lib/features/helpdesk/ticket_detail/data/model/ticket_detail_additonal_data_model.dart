import "package:image_picker/image_picker.dart";
import "package:equatable/equatable.dart";

class TicketDetailAdditionalData extends Equatable {
  String comments = "";
  bool isExpanded = false;
  String ticketId = "";
  bool isSubmitEnabled = false;
  List<XFile> files = [];

  @override
  List<Object?> get props =>
      [comments, ticketId, isSubmitEnabled, files, isExpanded];
}

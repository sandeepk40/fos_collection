import "package:image_picker/image_picker.dart";
import "package:equatable/equatable.dart";

// ignore: must_be_immutable
class TicketDetailAdditionalData extends Equatable {
  String comments = "";
  String ticketId = "";
  bool isExpanded = false;
  bool isSubmitEnabled = false;
  List<XFile> files = [];

  @override
  List<Object?> get props => [
        comments,
        isExpanded,
        isSubmitEnabled,
        ticketId,
        files,
      ];
}

import "package:image_picker/image_picker.dart";
import "package:equatable/equatable.dart";

// ignore: must_be_immutable
class TicketDetailAdditionalData extends Equatable {
  late String comments;
  late String ticketId;
  late bool isExpanded;
  late bool isSubmitEnabled;
  late List<XFile> files = [];

  TicketDetailAdditionalData({
    this.comments = "",
    this.isExpanded = false,
    this.isSubmitEnabled = false,
    this.ticketId = "",
  });

  @override
  List<Object?> get props => [
        comments,
        isExpanded,
        isSubmitEnabled,
        ticketId,
        files,
      ];
}

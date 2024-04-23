import "package:image_picker/image_picker.dart";
import "package:equatable/equatable.dart";

class TicketDetailAdditionalData extends Equatable {
  final String comments;
  final bool isExpanded;
  final String ticketId;
  final bool isSubmitEnabled;
  final List<XFile> files;

  const TicketDetailAdditionalData({
    this.comments = "",
    this.isExpanded = false,
    this.ticketId = "",
    this.isSubmitEnabled = false,
    this.files = const [],
  });

  TicketDetailAdditionalData copyWith({
    bool? isExpanded,
    List<XFile>? files,
    String? comments,
    String? ticketId,
    bool? isSubmitEnabled,
  }) {
    return TicketDetailAdditionalData(
      isExpanded: isExpanded ?? this.isExpanded,
      files: files ?? this.files,
      comments: comments ?? this.comments,
      ticketId: ticketId ?? this.ticketId,
      isSubmitEnabled: isSubmitEnabled ?? this.isSubmitEnabled,
    );
  }

  // const TicketDetailAdditionalData({
  //   this.comments = "",
  //   this.isExpanded = false,
  //   this.ticketId = "",
  //   this.isSubmitEnabled = false,
  //   this.files = const [],
  // });

  @override
  List<Object?> get props =>
      [comments, ticketId, isSubmitEnabled, files, isExpanded];
}

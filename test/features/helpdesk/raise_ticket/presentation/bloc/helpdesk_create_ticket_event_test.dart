import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/helpdesk/raise_ticket/presentation/bloc/helpdesk_create_ticket_bloc.dart";

void main() {
  group("Helpdesk Events", () {
    test("GetInitialValues should have correct props", () {
      // Arrange
      final event1 = GetInitialValues();
      final event2 = GetInitialValues();

      // Act & Assert
      expect(event1.props, equals(event2.props));
    });

    test("OnSelectedIssue should have correct props", () {
      // Arrange
      final event1 = OnSelectedIssue(selectedIssue: "", selectedIndex: 0);
      final event2 = OnSelectedIssue(selectedIssue: "", selectedIndex: 0);

      // Act & Assert
      expect(event1.props, equals(event2.props));
    });

    test("OnCommentUpdated should have correct props", () {
      // Arrange
      final event1 = OnCommentUpdated(comments: "");
      final event2 = OnCommentUpdated(comments: "");

      // Act & Assert
      expect(event1.props, equals(event2.props));
    });

    test("OnSelectedSubIssue should have correct props", () {
      // Arrange
      final event1 = OnSelectedSubIssue(selectedSubIssue: "");
      final event2 = OnSelectedSubIssue(selectedSubIssue: "");

      // Act & Assert
      expect(event1.props, equals(event2.props));
    });

    test("UpdateMediaList should have correct props", () {
      // Arrange
      final event1 = UpdateMediaList(fileList: []);
      final event2 = UpdateMediaList(fileList: []);

      // Act & Assert
      expect(event1.props, equals(event2.props));
    });
    test("OnMediaItemRemoved should have correct props", () {
      // Arrange
      final event1 = OnMediaItemRemoved(fileList: [], index: 0);
      final event2 = OnMediaItemRemoved(fileList: [], index: 0);

      // Act & Assert
      expect(event1.props, equals(event2.props));
    });
    test("OnSubmitEvent should have correct props", () {
      // Arrange
      final event1 = OnSubmitEvent();
      final event2 = OnSubmitEvent();

      // Act & Assert
      expect(event1.props, equals(event2.props));
    });
    test("ResetDataEvent should have correct props", () {
      // Arrange
      final event1 = ResetDataEvent();
      final event2 = ResetDataEvent();

      // Act & Assert
      expect(event1.props, equals(event2.props));
    });
  });
}

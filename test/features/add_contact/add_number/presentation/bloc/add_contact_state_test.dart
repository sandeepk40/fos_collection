import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/add_contact/add_number/domain/entities/add_contact_entity.dart";
import "package:fos_collection/features/add_contact/add_number/presentation/bloc/add_contact_bloc.dart";

void main() {
  group("AddContactDataState", () {
    test("copyWith should create a new state with the provided values", () {
      final initialState = AddContactDataState(
          data: AddContactEntity(),
          key: 1,
          status: AddContactStatus.loading,
          alert: AddContactAlert.noValidNumber,
          toastMessage: AddContactToastMessage.failure,
          isShowLoader: true,
          isNumberDuplicate: false,
          isSearched: true,
          isSaveWithoutOtp: true);

      final newState = initialState.copyWith(
          status: AddContactStatus.success,
          alert: AddContactAlert.noValidNumber,
          toastMessage: AddContactToastMessage.noRecordFound,
          isShowLoader: false,
          isNumberDuplicate: true,
          isSearched: false,
          isSaveWithoutOtp: true);

      expect(newState.status, equals(AddContactStatus.success));
      expect(newState.alert, equals(AddContactAlert.noValidNumber));
      expect(
          newState.toastMessage, equals(AddContactToastMessage.noRecordFound));
      expect(newState.isShowLoader, equals(false));
      expect(newState.isNumberDuplicate, equals(true));
      expect(newState.isSearched, equals(false));

      // Other properties should remain the same
      expect(newState.data, equals(initialState.data));
      expect(newState.key, equals(initialState.key));
    });

    test("props should return a list of all state properties", () {
      final state = AddContactDataState(
        data: AddContactEntity(),
        key: 1,
        status: AddContactStatus.loading,
        alert: AddContactAlert.noValidNumber,
        toastMessage: AddContactToastMessage.failure,
        isShowLoader: true,
        isNumberDuplicate: false,
        isSearched: true,
        isSaveWithoutOtp: true,
      );

      final props = state.props;

      // Verify the number of properties in the state
      expect(
          props.length, equals(10)); // Adjusted to 9 as the 'key' is included

      // Verify that all properties are included in the props list
      expect(props.contains(state.data), equals(true));
      expect(props.contains(state.key), equals(true));
      expect(props.contains(state.status), equals(true));
      expect(props.contains(state.alert), equals(true));
      expect(props.contains(state.toastMessage), equals(true));
      expect(props.contains(state.isShowLoader), equals(true));
      expect(props.contains(state.isNumberDuplicate), equals(true));
      expect(props.contains(state.isSearched), equals(true));
      expect(props.contains(state.isSaveWithoutOtp), equals(true));
    });
  });
}

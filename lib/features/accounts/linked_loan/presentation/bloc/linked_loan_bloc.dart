import 'package:bloc/bloc.dart';
import "package:meta/meta.dart";

part 'linked_loan_event.dart';
part 'linked_loan_state.dart';

class LinkedLoanBloc extends Bloc<LinkedLoanEvent, LinkedLoanState> {
  LinkedLoanBloc() : super(LinkedLoanInitial()) {
    on<LinkedLoanEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}

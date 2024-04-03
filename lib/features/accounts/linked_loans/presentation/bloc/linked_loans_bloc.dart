import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'linked_loans_event.dart';
part 'linked_loans_state.dart';

class LinkedLoansBloc extends Bloc<LinkedLoansEvent, LinkedLoansState> {
  LinkedLoansBloc() : super(LinkedLoansInitial()) {
    on<LinkedLoansEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}

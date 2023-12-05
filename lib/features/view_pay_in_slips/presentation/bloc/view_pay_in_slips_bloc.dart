import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'view_pay_in_slips_event.dart';
part 'view_pay_in_slips_state.dart';

class ViewPayInSlipsBloc
    extends Bloc<ViewPayInSlipsEvent, ViewPayInSlipsState> {
  ViewPayInSlipsBloc() : super(ViewPayInSlipsInitial()) {
    on<ViewPayInSlipsEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}

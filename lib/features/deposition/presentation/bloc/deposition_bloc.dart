import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'deposition_event.dart';
part 'deposition_state.dart';

class DepositionBloc extends Bloc<DepositionEvent, DepositionState> {
  DepositionBloc() : super(DepositionInitial()) {
    on<DepositionEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}

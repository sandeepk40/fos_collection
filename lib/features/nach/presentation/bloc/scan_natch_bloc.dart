import 'dart:async';

import 'package:bloc/bloc.dart';
import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";
import 'package:meta/meta.dart';

part 'scan_natch_event.dart';
part 'scan_natch_state.dart';

class ScanNatchBloc extends Bloc<ScanNatchEvent, ScanNatchState> {
  ScanNatchBloc() : super(ScanNatchInitial()) {
    on<ScanNatchEvent>((event, emit) {
      // TODO: implement event handler
    });

    on<ScanNatchUpdateMediaListEvent>(_setMediaList);
  }


  Future<void> _setMediaList(
      ScanNatchUpdateMediaListEvent event, Emitter<ScanNatchState> emit) async {
    emit(state);
    //count++;
    //data.files.addAll(event.fileList);
    // emit(state.copyWith(
    //     data: data,
    //     state_key: ValueKey(count),
    //     status: HelpDeskCreateTicketStatus.none));
    debugPrint('-------debugPrint---');
  }
}

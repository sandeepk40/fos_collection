import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";

@immutable
abstract class MyTeamsEvent extends Equatable {
  const MyTeamsEvent();
  @override
  List<Object> get props => [];
}

class MyTeamsInitialEvent extends MyTeamsEvent {
  const MyTeamsInitialEvent();
}

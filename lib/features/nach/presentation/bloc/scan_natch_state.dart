part of 'scan_natch_bloc.dart';


enum ScanNatchStatus {
  initial,
  success,
  loading,
  failure,
  none,
}

@immutable
abstract class ScanNatchState {}

class ScanNatchInitial extends ScanNatchState {}

part of 'scan_natch_bloc.dart';

@immutable
abstract class ScanNatchEvent extends Equatable {
  // @override
  // List<Object> get props => [];

}


class ScanNatchInitialEvent extends ScanNatchEvent {
  @override
  // TODO: implement props
  List<Object?> get props => throw UnimplementedError();
}
class ScanNatchUpdateMediaListEvent extends ScanNatchEvent {
  final String file;

  ScanNatchUpdateMediaListEvent(this.file);

  @override
  List<Object?> get props => [file];

}

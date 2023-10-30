import 'package:flutter_test/flutter_test.dart';
import 'package:fos_collection/features/home/presentation/bloc/collection_home_bloc.dart';

void main() {
  setUp(() {});

  tearDown(() {});

  test('two StartAccountSyncEvent event are equal', () {
    expect(StartAccountSyncEvent(), equals(StartAccountSyncEvent()));
  });
}
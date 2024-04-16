abstract class TickerProvider {
  Stream<int> tick({required int ticks});
}

class TickerImpl implements TickerProvider {
  const TickerImpl();

  @override
  Stream<int> tick({required int ticks}) {
    return Stream.periodic(Duration(seconds: 1), (x) => ticks - x - 1)
        .take(ticks);
  }
}

class Ticker  {
  final TickerProvider tickerProvider;
  Ticker(this.tickerProvider);

  Stream<int> tick({required int ticks}) {
    return tickerProvider.tick(ticks: ticks);
  }
}

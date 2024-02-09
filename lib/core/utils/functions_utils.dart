T? tryFunction<T>(T? Function() fx) {
  try {
    return fx();
  } catch (e) {
    return null;
  }
}

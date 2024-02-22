extension ListExtension<E> on List<E> {
  E? safe(int index) {
    if (index <= (length - 1)) {
      return this[index];
    }
    return null;
  }
}

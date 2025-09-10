extension ListX<T> on List {
  T? getOrNull(int index) => index < length && index >= 0 ? this[index] : null;
}
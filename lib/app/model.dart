final class Counter {
  final int value;
  const Counter(this.value);

  Counter inc() => Counter(value + 1);
  Counter dec() => Counter(value - 1);
}

final class AppModel {
  final Counter? counter;
  const AppModel({this.counter});

  AppModel copyWith({Counter? counter}) =>
      AppModel(counter: counter ?? this.counter);
}

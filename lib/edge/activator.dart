import 'effects.dart';

typedef Enqueue<E> = void Function(E event);

Future<void> activate(
  List<Effect> effects, {
  void Function(Object e)? enqueue,
}) async {
  for (final fx in effects) {
    switch (fx) {
      case PrintEffect(:final message):
        // ignore: avoid_print
        print(message);
        break;
    }
  }
}

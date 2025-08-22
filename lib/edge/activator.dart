/// lib/edge/activators.dart
library;

import 'effects.dart';

typedef Enqueue<E> = void Function(E event);

Future<void> activate<E>(List<Effect> effects, {Enqueue<E>? enqueue}) async {
  for (final fx in effects) {
    switch (fx) {
      case PrintEffect(:final message):
        // ignore: avoid_print
        print(message);
        break;
    }
  }
}

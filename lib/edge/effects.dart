/// lib/edge/effects.dart
/// Contains the flat sum type of effects used in the app.
library;

sealed class Effect {
  const Effect();
}

final class PrintEffect extends Effect {
  final String message;
  const PrintEffect(this.message);
}

/// lib/contracts/events.dart
library;

sealed class AppEvent {
  const AppEvent();
}

final class Increment extends AppEvent {
  const Increment();
}

final class Decrement extends AppEvent {
  const Decrement();
}

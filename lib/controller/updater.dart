/// lib/controller/updater.dart
library;
 
import '../contracts/shape.dart';
import '../contracts/events.dart';
import '../contracts/models.dart';
import '../edge/effects.dart';

AppModel appUpdate(AppModel m, AppEvent e) {
  final c = m.counter ?? const Counter(0);
  switch (e) {
    case Increment():
      return AppModel(counter: c.inc());
    case Decrement():
      return AppModel(counter: c.dec());
  }
}

List<Effect> appCompose(AppModel m, AppEvent e) {
  switch (e) {
    case Increment() || Decrement():
      final v = m.counter?.value;
      return (v == null) ? const [] : [PrintEffect('Global counter = $v')];
  }
}

typedef AppUpdate = Update<AppModel, AppEvent>;
typedef AppCompose = ComposeEffects<AppModel, AppEvent, Effect>;

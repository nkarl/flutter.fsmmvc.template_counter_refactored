/// lib/core/kernel.dart
library;

/// Update: pure, deterministic state transition.
/// Law: ∀m,e. update(m,e) is referentially transparent.
typedef Update<M, E> = M Function(M, E);

/// Compose: pure, deterministic effect planning from post-state.
/// Law: depends only on (m’,e); no I/O.
typedef ComposeEffects<M, E, FX> = List<FX> Function(M, E);

/// Activate: impure interpreter of effects.
/// Law: side effects only; no domain state mutation.
typedef Activate<FX, E> =
    Future<void> Function(List<FX> effects, {void Function(E event)? enqueue});

/// Reconcile: policy to merge prev & next state.
/// Law: defaults to identity, must be idempotent.
typedef Reconcile<M> = M Function(M prev, M next);

/// Product of next model + planned effects.
typedef ModelEffects<M, FX> = ({M model, List<FX> effects});

/// One pure step: apply update, then plan effects from the post-state.
ModelEffects<M, FX> step<M, E, FX>(
  Update<M, E> update,
  ComposeEffects<M, E, FX> compose,
  M m,
  E e,
) {
  final next = update(m, e);
  final fx = compose(next, e); // compose from post-state
  return (model: next, effects: fx);
}

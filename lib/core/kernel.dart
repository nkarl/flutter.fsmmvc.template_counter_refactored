/// This is the kernel of the application where FSM is modeled.
library;

/// Type alias for the pure model-state transitions, given an Event, update the Model
/// to the next state.
typedef Update<M, E> = M Function(M, E);

// Type alias for the function that plans effects based on the Model and some Event.
typedef PlanEffects<M, E, FX> = List<FX> Function(M, E);

// Type alias for a simple product type to store model-state and the planned Effects.
typedef PlannedEffects<M, FX> = ({M model, List<FX> effects});

// Function that steps through each Model-state and collate event with a List of Effects.
PlannedEffects<M, FX> step<M, E, FX>(
  Update<M, E> update,
  PlanEffects<M, E, FX> planEffects,
  M m,
  E e,
) {
  final next = update(m, e);
  final fx = planEffects(next, e);
  return (model: next, effects: fx);
}

// Thread the model and fold all Effects from a list of Events.
PlannedEffects<M, FX> foldEffects<M, E, FX>(
  Update<M, E> update,
  PlanEffects<M, E, FX> planEffects,
  M m,
  List<E> es,
) => es.fold<PlannedEffects<M, FX>>((model: m, effects: <FX>[]), (acc, e) {
  final now = step(update, planEffects, m, e);
  acc.effects.addAll(now.effects);
  return (model: now.model, effects: acc.effects);
});

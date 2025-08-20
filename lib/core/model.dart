/// This defines the shape of the Model. Might be extended to accomodate functor laws.
library;

final class Model<S> {
  final S state;
  const Model(this.state);
}

/// modeling `fmap`.
extension ModelFunctor<S> on Model<S> {
  Model<T> map<T>(T Function(S) f) => Model(f(state));
}

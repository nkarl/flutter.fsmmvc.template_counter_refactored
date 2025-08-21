/// lib/app/controller.dart
library;

import 'dart:collection';
import 'package:flutter/foundation.dart';
import 'package:fsm_counter_app/core/contracts.dart';

M _identity<M>(M _, M next) => next;

/// `Controller<M,E,FX>` — minimal sequencer/orchestrator.
/// - Holds the mutable model cell.
/// - Sequences steps and calls the edge activator.
/// - Optional queued mode for FX→E feedback.
final class Controller<M, E, FX> extends ChangeNotifier {
  M _model;
  M get model => _model;

  final Update<M, E> _update;
  final ComposeEffects<M, E, FX> _compose;
  final Activate<FX, E> _activate;
  final Reconcile<M> _reconcile;

  // Optional queued mode
  final bool _queued;
  final Queue<E> _q = Queue<E>();
  bool _draining = false;

  Controller({
    required M initial,
    required Update<M, E> update,
    required ComposeEffects<M, E, FX> compose,
    required Activate<FX, E> activate,
    Reconcile<M>? reconcile,
    bool queued = false,
  }) : _model = initial,
       _update = update,
       _compose = compose,
       _activate = activate,
       _reconcile = reconcile ?? _identity<M>,
       _queued = queued;

  /// Single-shot (minimal): no queue, no FX→E feedback.
  void send(E e) {
    final out = step<M, E, FX>(_update, _compose, _model, e);
    _model = _reconcile(_model, out.model);
    notifyListeners();
    _activate(out.effects);
  }

  /// Queued (serialized). Effects may enqueue events via activator.
  void dispatch(E e) {
    if (!_queued) {
      send(e);
      return;
    }
    _q.add(e);
    _drain();
  }

  void _drain() {
    if (_draining) return;
    _draining = true;
    try {
      while (_q.isNotEmpty) {
        final e = _q.removeFirst();

        final out = step<M, E, FX>(_update, _compose, _model, e);
        _model = _reconcile(_model, out.model);
        notifyListeners();

        _activate(
          out.effects,
          enqueue: (evt) {
            // Guard the queue type in case activator sends a supertype.
            _q.add(evt);
          },
        );
      }
    } finally {
      _draining = false;
    }
  }
}

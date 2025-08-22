/// lib/view/home.dart
library;

import 'package:flutter/material.dart';

import '../contracts/events.dart';
import '../contracts/models.dart';
import '../controller/core.dart';
import '../edge/effects.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title, required this.controller});

  final String title;
  final Controller<AppModel, AppEvent, Effect> controller;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        final value = widget.controller.model.counter?.value ?? 0;
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
            title: Text(widget.title),
          ),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                const Text('You have pushed the button this many times:'),
                Text(
                  '$value',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ],
            ),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
          floatingActionButton: Column(
            mainAxisSize: MainAxisSize.min, // ← key line: shrink-wrap
            crossAxisAlignment:
                CrossAxisAlignment.end, // keeps them right-aligned
            children: [
              FloatingActionButton(
                onPressed: () => widget.controller.send(const Increment()),
                tooltip: 'Increment',
                child: const Icon(Icons.add),
              ), // This trailing comma makes auto-formatting nicer for build methods.
              const SizedBox(height: 12),
              FloatingActionButton(
                onPressed: () => widget.controller.send(const Decrement()),
                tooltip: 'Decrement',
                child: const Icon(Icons.remove),
              ), // This trailing comma makes auto-formatting nicer for build methods.
            ],
          ),
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:fsm_counter_app/app/event.dart';
import 'package:fsm_counter_app/edge/effects.dart';

import 'app/controller.dart';
import 'app/model.dart';
import 'app/updater.dart';
import 'edge/activator.dart';
import 'view/home.dart';

void main() {
  Future<void> activateForApp(
    List<Effect> fx, {
    void Function(AppEvent e)? enqueue,
  }) {
    return activate(
      fx,
      enqueue: (enqueue == null)
          ? null
          : (obj) {
              if (obj is AppEvent) enqueue(obj);
            },
    );
  }

  final controller = Controller(
    initial: const AppModel(counter: null), // start local; not promoted
    update: appUpdate,
    compose: appCompose,
    activate: activateForApp,
    queued: false,
  );
  runApp(MyApp(controller: controller));
}

class MyApp extends StatelessWidget {
  final Controller<AppModel, AppEvent, Effect> controller;
  const MyApp({super.key, required this.controller});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MyHomePage(title: 'Flutter Demo Home Page', controller: controller),
    );
  }
}

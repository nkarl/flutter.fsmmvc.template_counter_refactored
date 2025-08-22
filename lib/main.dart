import 'package:flutter/material.dart';

import 'contracts/events.dart';
import 'contracts/models.dart';
import 'controller/core.dart';
import 'controller/updater.dart';
import 'edge/activator.dart';
import 'edge/effects.dart';
import 'view/home.dart';

void main() {
  final controller = Controller<AppModel, AppEvent, Effect>(
    initial: const AppModel(counter: null), // start local; not promoted
    update: appUpdate,
    compose: appCompose,
    activate: activate,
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

import 'dart:async';

import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(GameWidget(game: PongGame(),));
}

class PongGame extends FlameGame {
  PongGame(): super(world: PongWorld());
}

class PongWorld extends World {
  @override
  FutureOr<void> onLoad() async {
    await super.onLoad();
    add(PongBall());
  }
}

class PongBall extends CircleComponent {
  PongBall(): super(radius: 20, anchor: .center, paint: Paint()..color = Colors.green);
}


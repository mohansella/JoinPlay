import 'package:material_ui/material_ui.dart';

class Box2dDebugWidget extends StatefulWidget {
  const Box2dDebugWidget({super.key});

  @override
  State<StatefulWidget> createState() => _WidgetState();
}

class _WidgetState extends State<Box2dDebugWidget> {
  @override
  Widget build(BuildContext context) {
    return Text('box2d widget');
  }
}

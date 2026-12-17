import 'package:join_play/app/app_init.dart';
import 'package:join_play/app/app_widget.dart';
import 'package:material_ui/material_ui.dart';

void main() async {
  await AppInit.initialize();
  runApp(AppWidget());
}

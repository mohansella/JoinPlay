import 'package:join_play/app/app_router.dart';
import 'package:material_ui/material_ui.dart';

class AppWidget extends StatelessWidget {
  const AppWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      theme: ThemeData.dark(),
      routerConfig: AppRouter.getConfig(),
    );
  }
}

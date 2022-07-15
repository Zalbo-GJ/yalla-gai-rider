import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import 'core/injections/injection_container.dart';
import 'core/routes/router_config.dart';
import 'core/utils/bloc_observer.dart';
import 'core/utils/bloc_providers.dart';

void main() async {
  await dotenv.load();
  
  await injectionInit();
  Bloc.observer = MyGlobalObserver();

  runApp(ResponsiveSizer(
    builder: (context, orientation, screenType) {
      return MultiBlocProvider(
        providers: getAllBlocProviders(),
        child: const YallaGai(),
      );
    },
  ));
}

class YallaGai extends StatelessWidget {
  const YallaGai({super.key});

  @override
  Widget build(BuildContext context) {
    return AppRouter();
  }
}

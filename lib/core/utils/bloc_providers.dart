import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/authentication/presentation/bloc/sign_in_bloc/sign_in_bloc.dart';
import '../injections/injection_container.dart';



List<BlocProvider> getAllBlocProviders() {
  return [
    BlocProvider<SignInBloc>(create: (_) => getIt<SignInBloc>()),

    //! Questions

    
  ];
}

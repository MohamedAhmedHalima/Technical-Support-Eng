import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/auth/login/logic/auth_state_bloc/auth_status_bloc.dart';
import 'service_locator.dart';

class ProviderList {
  List<BlocProvider> get providers => [

    BlocProvider<UserAuthStatusBloc>(
      create: (_) => getIt<UserAuthStatusBloc>(),
    ),

  ];

}

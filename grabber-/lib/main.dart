import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grabber/core/router/app_router.dart';
import 'package:grabber/features/auth/cubit/auth_cubit.dart';
import 'package:grabber/features/auth/data/auth_remote_data_source_impl.dart';
import 'package:grabber/features/auth/reposittory/auth_repository_impl.dart';
import 'package:grabber/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const GrabberGrocrey());
}

class GrabberGrocrey extends StatelessWidget {
  const GrabberGrocrey({super.key});

  @override
  Widget build(BuildContext context) {
    //Set the fit size (Find your UI design, look at the dimensions of the device screen and fill it in,unit in dp)
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      // Use builder only if you need to use library outside ScreenUtilInit context
      builder: (_, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) =>
                  AuthCubit(AuthRepositoryImpl(AuthRemoteDataSourceImpl())),
            ),
          ],
          child: MaterialApp.router(
            debugShowCheckedModeBanner: false,
            routerConfig: router,
            title: 'Grabber',
          ),
        );
      },
    );
  }
}

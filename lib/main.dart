import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'nexfaculty/routes.dart';
import 'nexfaculty/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: NexFacultyApp()));
}

class NexFacultyApp extends ConsumerWidget {
  const NexFacultyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return ScreenUtilInit(
      designSize: const Size(1440, 1024),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          title: 'NexFaculty',
          debugShowCheckedModeBanner: false,
          routerConfig: router,
          theme: NexFacultyTheme.light,
        );
      },
    );
  }
}

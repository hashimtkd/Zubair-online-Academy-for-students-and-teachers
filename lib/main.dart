import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_bloc.dart';
import 'features/auth/screens/splash_screen.dart';

import 'features/auth/bloc/auth_bloc.dart';
import 'features/teacher/bloc/teacher_bloc.dart';
import 'features/student/bloc/student_bloc.dart';
import 'features/notifications/bloc/notification_bloc.dart';
import 'features/chat/bloc/chat_bloc.dart';

import 'features/leave/bloc/leave_bloc.dart';
import 'features/tracking/bloc/tracking_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ThemeBloc()..add(LoadThemeEvent())),
        BlocProvider(create: (context) => AuthBloc()),
        BlocProvider(create: (context) => TeacherBloc()..add(LoadStudentsEvent())),
        BlocProvider(create: (context) => StudentBloc()),
        BlocProvider(create: (context) => NotificationBloc()..add(LoadNotificationsEvent())),
        BlocProvider(create: (context) => ChatBloc()),
        BlocProvider(create: (context) => LeaveBloc()..add(LoadLeavesEvent())),
        BlocProvider(create: (context) => TrackingBloc()),
      ],
      child: const ZubairAcademyApp(),
    ),
  );
}

class ZubairAcademyApp extends StatelessWidget {
  const ZubairAcademyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        final double fontFactor = state.useLargeText ? 1.2 : 1.0;
        
        return MaterialApp(
          title: 'Zubair Academy',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme.copyWith(
            textTheme: AppTheme.lightTheme.textTheme.apply(fontSizeFactor: fontFactor),
          ),
          darkTheme: AppTheme.darkTheme.copyWith(
            textTheme: AppTheme.darkTheme.textTheme.apply(fontSizeFactor: fontFactor),
          ),
          themeMode: state.themeMode,
          home: const SplashScreen(),
        );
      },
    );
  }
}

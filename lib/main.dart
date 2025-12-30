// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       theme: ThemeData(
//         // This is the theme of your application.
//         //
//         // TRY THIS: Try running your application with "flutter run". You'll see
//         // the application has a purple toolbar. Then, without quitting the app,
//         // try changing the seedColor in the colorScheme below to Colors.green
//         // and then invoke "hot reload" (save your changes or press the "hot
//         // reload" button in a Flutter-supported IDE, or press "r" if you used
//         // the command line to start the app).
//         //
//         // Notice that the counter didn't reset back to zero; the application
//         // state is not lost during the reload. To reset the state, use hot
//         // restart instead.
//         //
//         // This works for code too, not just values: Most code changes can be
//         // tested with just a hot reload.
//         colorScheme: .fromSeed(seedColor: Colors.deepPurple),
//       ),
//       home: const MyHomePage(title: 'Flutter Demo Home Page'),
//     );
//   }
// }

// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key, required this.title});

//   // This widget is the home page of your application. It is stateful, meaning
//   // that it has a State object (defined below) that contains fields that affect
//   // how it looks.

//   // This class is the configuration for the state. It holds the values (in this
//   // case the title) provided by the parent (in this case the App widget) and
//   // used by the build method of the State. Fields in a Widget subclass are
//   // always marked "final".

//   final String title;

//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }

// class _MyHomePageState extends State<MyHomePage> {
//   int _counter = 0;

//   void _incrementCounter() {
//     setState(() {
//       // This call to setState tells the Flutter framework that something has
//       // changed in this State, which causes it to rerun the build method below
//       // so that the display can reflect the updated values. If we changed
//       // _counter without calling setState(), then the build method would not be
//       // called again, and so nothing would appear to happen.
//       _counter++;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     // This method is rerun every time setState is called, for instance as done
//     // by the _incrementCounter method above.
//     //
//     // The Flutter framework has been optimized to make rerunning build methods
//     // fast, so that you can just rebuild anything that needs updating rather
//     // than having to individually change instances of widgets.
//     return Scaffold(
//       appBar: AppBar(
//         // TRY THIS: Try changing the color here to a specific color (to
//         // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
//         // change color while the other colors stay the same.
//         backgroundColor: Theme.of(context).colorScheme.inversePrimary,
//         // Here we take the value from the MyHomePage object that was created by
//         // the App.build method, and use it to set our appbar title.
//         title: Text(widget.title),
//       ),
//       body: Center(
//         // Center is a layout widget. It takes a single child and positions it
//         // in the middle of the parent.
//         child: Column(
//           // Column is also a layout widget. It takes a list of children and
//           // arranges them vertically. By default, it sizes itself to fit its
//           // children horizontally, and tries to be as tall as its parent.
//           //
//           // Column has various properties to control how it sizes itself and
//           // how it positions its children. Here we use mainAxisAlignment to
//           // center the children vertically; the main axis here is the vertical
//           // axis because Columns are vertical (the cross axis would be
//           // horizontal).
//           //
//           // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
//           // action in the IDE, or press "p" in the console), to see the
//           // wireframe for each widget.
//           mainAxisAlignment: .center,
//           children: [
//             const Text('You have pushed the button this many times:'),
//             Text(
//               '$_counter',
//               style: Theme.of(context).textTheme.headlineMedium,
//             ),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _incrementCounter,
//         tooltip: 'Increment',
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
// }

// import 'package:booking_app/features/booking/data/repositories/booking_repo_impl.dart';
// import 'package:booking_app/features/booking/domain/repositories/booking_repo.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'core/network/dio_client.dart';
// import 'core/theme/app_theme.dart';
// import 'features/auth/data/datasources/auth_remote_datasource.dart';
// import 'features/auth/data/repositories/auth_repository_impl.dart';
// import 'features/auth/domain/repositories/auth_repository.dart';
// import 'features/auth/presentation/cubit/auth_cubit.dart';
// import 'features/auth/presentation/cubit/auth_state.dart';
// import 'features/auth/presentation/pages/login_page.dart';
// import 'features/booking/data/datasources/booking_remote_datasource.dart';

// import 'features/booking/presentation/cubit/booking_cubit.dart';
// import 'features/booking/presentation/pages/my_bookings_page.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   // System UI Setup
//   SystemChrome.setSystemUIOverlayStyle(
//     const SystemUiOverlayStyle(
//       statusBarColor: Colors.transparent,
//       statusBarIconBrightness: Brightness.dark,
//     ),
//   );

//   // Initialize SharedPreferences
//   final prefs = await SharedPreferences.getInstance();

//   // Initialize DioClient
//   final dioClient = DioClient(prefs);

//   // Initialize Repositories
//   final authRepository = AuthRepositoryImpl(
//     AuthRemoteDataSourceImpl(dioClient),
//     prefs,
//   );

//   final bookingRepository = BookingRepositoryImpl(
//     BookingRemoteDataSourceImpl(dioClient),
//   );

//   runApp(
//     BookingApp(
//       authRepository: authRepository,
//       bookingRepository: bookingRepository,
//     ),
//   );
// }

// class BookingApp extends StatelessWidget {
//   final AuthRepository authRepository;
//   final BookingRepository bookingRepository;

//   const BookingApp({
//     super.key,
//     required this.authRepository,
//     required this.bookingRepository,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return MultiBlocProvider(
//       providers: [
//         BlocProvider(
//           create: (context) => AuthCubit(authRepository)..checkAuthStatus(),
//         ),
//         BlocProvider(
//           create: (context) => BookingCubit(bookingRepository),
//         ),
//       ],
//       child: ScreenUtilInit(
//         designSize: const Size(375, 812),
//         minTextAdapt: true,
//         splitScreenMode: true,
//         builder: (context, child) {
//           return MaterialApp(
//             title: 'نظام الحجوزات',
//             debugShowCheckedModeBanner: false,
//             theme: AppTheme.lightTheme,
//             darkTheme: AppTheme.darkTheme,
//             themeMode: ThemeMode.light,
//             locale: const Locale('ar'),
//             builder: (context, widget) {
//               return Directionality(
//                 textDirection: TextDirection.rtl,
//                 child: widget!,
//               );
//             },
//             home: const SplashScreen(),
//           );
//         },
//       ),
//     );
//   }
// }

// class SplashScreen extends StatelessWidget {
//   const SplashScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocListener<AuthCubit, AuthState>(
//       listener: (context, state) {
//         if (state is AuthAuthenticated) {
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(builder: (_) => const MyBookingsPage()),
//           );
//         } else if (state is AuthUnauthenticated) {
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(builder: (_) => const LoginPage()),
//           );
//         }
//       },
//       child: const Scaffold(
//         body: Center(
//           child: CircularProgressIndicator(),
//         ),
//       ),
//     );
//   }
// }

import 'package:booking_app/features/user/booking/data/repositories/booking_repo_impl.dart';
import 'package:booking_app/features/user/booking/domain/repositories/booking_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'core/network/dio_client.dart';
import 'core/network/network_info.dart';
import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/data/datasources/auth_remote_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';

import 'features/user/booking/data/datasources/booking_remote_datasource.dart';
import 'features/user/booking/data/datasources/user_service_datasource.dart';
import 'features/user/booking/data/repositories/user_service_repository_impl.dart';
import 'features/user/booking/domain/repositories/user_service_repository.dart';
import 'features/user/booking/presentation/cubit/user_service_cubit.dart';

import 'features/user/booking/presentation/cubit/booking_cubit.dart';

import 'features/user/notifications/data/datasources/notification_remote_datasource.dart';
import 'features/user/notifications/data/datasources/booking_reminder_remote_datasource.dart';
import 'features/user/notifications/data/repositories/notification_repository_impl.dart';
import 'features/user/notifications/data/repositories/booking_reminder_repository_impl.dart';
import 'features/user/notifications/domain/usecases/delete_all_notifications_use_case.dart';
import 'features/user/notifications/domain/usecases/delete_notification_use_case.dart';
import 'features/user/notifications/domain/usecases/get_notifications_use_case.dart';
import 'features/user/notifications/domain/usecases/get_upcoming_reminders_use_case.dart';
import 'features/user/notifications/domain/usecases/mark_all_notifications_read_use_case.dart';
import 'features/user/notifications/domain/usecases/mark_notification_read_use_case.dart';
import 'features/user/notifications/presentation/cubit/notification_cubit.dart';
import 'features/user/notifications/presentation/cubit/reminder_cubit.dart';

import 'features/admin/data/dataresourse/admin_booking_datasource.dart';
import 'features/admin/data/dataresourse/service_datasource.dart';
import 'features/admin/data/dataresourse/admin_user_datasource.dart';
import 'features/admin/data/repositories/admin_booking_repository_impl.dart';
import 'features/admin/data/repositories/service_repository_impl.dart';
import 'features/admin/data/repositories/admin_user_repository_impl.dart';
import 'features/admin/presentation/cubit/admin_booking_cubit.dart';
import 'features/admin/presentation/cubit/admin_service_cubit.dart';
import 'features/admin/presentation/cubit/admin_user_cubit.dart';

import 'core/theme/theme_cubit.dart';
import 'features/splash/presentation/pages/splash_page.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   // Initialize Date Formatting for Arabic
//   await initializeDateFormatting('ar', null);

//   // System UI Setup
//   SystemChrome.setSystemUIOverlayStyle(
//     const SystemUiOverlayStyle(
//       statusBarColor: Colors.transparent,
//       statusBarIconBrightness: Brightness.dark,
//     ),
//   );

//   // Initialize SharedPreferences
//   final prefs = await SharedPreferences.getInstance();

//   // Initialize ThemeCubit
//   final themeCubit = ThemeCubit(prefs);

//   // Initialize DioClient
//   final dioClient = DioClient(prefs);

//   // Initialize Repositories
//   final authRepository = AuthRepositoryImpl(
//     AuthRemoteDataSourceImpl(dioClient),
//     prefs,
//   );

//   final bookingRepository = BookingRepositoryImpl(
//     BookingRemoteDataSourceImpl(dioClient),
//   );

//   // Admin Repositories
//   final adminBookingRepository = AdminBookingRepositoryImpl(
//     AdminBookingDataSourceImpl(dioClient),
//   );
//   final adminServiceRepository = ServiceRepositoryImpl(
//     ServiceDataSourceImpl(dioClient),
//   );
//   final adminUserRepository = AdminUserRepositoryImpl(
//     AdminUserDataSourceImpl(dioClient),
//   );

//   runApp(
//     BookingApp(
//       authRepository: authRepository,
//       bookingRepository: bookingRepository,
//       adminBookingRepository: adminBookingRepository,
//       adminServiceRepository: adminServiceRepository,
//       adminUserRepository: adminUserRepository,
//       themeCubit: themeCubit,
//     ),
//   );
// }

// class BookingApp extends StatelessWidget {
//   final AuthRepository authRepository;
//   final BookingRepository bookingRepository;
//   final AdminBookingRepositoryImpl adminBookingRepository;
//   final ServiceRepositoryImpl adminServiceRepository;
//   final AdminUserRepositoryImpl adminUserRepository;
//   final ThemeCubit themeCubit;

//   const BookingApp({
//     super.key,
//     required this.authRepository,
//     required this.bookingRepository,
//     required this.adminBookingRepository,
//     required this.adminServiceRepository,
//     required this.adminUserRepository,
//     required this.themeCubit,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return MultiBlocProvider(
//       providers: [
//         BlocProvider(
//           create: (context) => AuthCubit(authRepository)..checkAuthStatus(),
//         ),
//         BlocProvider(create: (context) => BookingCubit(bookingRepository)),
//         BlocProvider(
//           create: (context) => AdminBookingCubit(adminBookingRepository),
//         ),
//         BlocProvider(
//           create: (context) => AdminServiceCubit(adminServiceRepository),
//         ),
//         BlocProvider(create: (context) => AdminUserCubit(adminUserRepository)),
//         // BlocProvider.value(
//         //   value: themeCubit,
//         // ),
//         BlocProvider(create: (_) => themeCubit),
//       ],
//       child: BlocBuilder<ThemeCubit, ThemeMode>(
//         builder: (context, themeMode) {
//           return ScreenUtilInit(
//             designSize: const Size(375, 812),
//             minTextAdapt: true,
//             splitScreenMode: true,
//             builder: (context, child) {
//               return MaterialApp(
//                 title: 'نظام الحجوزات',
//                 debugShowCheckedModeBanner: false,
//                 theme: AppTheme.lightTheme,
//                 darkTheme: AppTheme.darkTheme,
//                 themeMode: themeMode,
//                 locale: const Locale('ar'),
//                 supportedLocales: const [Locale('ar')],
//                 localizationsDelegates: const [
//                   GlobalMaterialLocalizations.delegate,
//                   GlobalWidgetsLocalizations.delegate,
//                   GlobalCupertinoLocalizations.delegate,
//                 ],
//                 builder: (context, widget) {
//                   return Directionality(
//                     textDirection: TextDirection.rtl,
//                     child: widget!,
//                   );
//                 },
//                 home: const SplashPage(),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }



void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Date Formatting for Arabic
  await initializeDateFormatting('ar', null);

  // Initialize network status listener (online/offline)
  await NetworkInfo.instance.initialize();
  
  // System UI Setup
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  
  // Initialize SharedPreferences
  final prefs = await SharedPreferences.getInstance();
  
  // Initialize DioClient
  final dioClient = DioClient(prefs);
  
  // Initialize Repositories
  final authRepository = AuthRepositoryImpl(
    AuthRemoteDataSourceImpl(dioClient),
    prefs,
  );
  
  final bookingRepository = BookingRepositoryImpl(
    BookingRemoteDataSourceImpl(dioClient, prefs),
  );

  final userServiceRepository = UserServiceRepositoryImpl(
    UserServiceDataSourceImpl(dioClient),
  );
  
  // Admin Repositories
  final adminBookingRepository = AdminBookingRepositoryImpl(
    AdminBookingDataSourceImpl(dioClient),
  );
  
  final adminServiceRepository = ServiceRepositoryImpl(
    ServiceDataSourceImpl(dioClient),
  );
  
  final adminUserRepository = AdminUserRepositoryImpl(
    AdminUserDataSourceImpl(dioClient),
  );
  
  runApp(
    BookingApp(
      authRepository: authRepository,
      bookingRepository: bookingRepository,
      adminBookingRepository: adminBookingRepository,
      adminServiceRepository: adminServiceRepository,
      adminUserRepository: adminUserRepository,
      userServiceRepository: userServiceRepository,
      prefs: prefs,
    ),
  );
}

class BookingApp extends StatelessWidget {
  final AuthRepository authRepository;
  final BookingRepository bookingRepository;
  final AdminBookingRepositoryImpl adminBookingRepository;
  final ServiceRepositoryImpl adminServiceRepository;
  final AdminUserRepositoryImpl adminUserRepository;
  final UserServiceRepository userServiceRepository;
  final SharedPreferences prefs;

  const BookingApp({
    super.key,
    required this.authRepository,
    required this.bookingRepository,
    required this.adminBookingRepository,
    required this.adminServiceRepository,
    required this.adminUserRepository,
    required this.userServiceRepository,
    required this.prefs,
  });

  @override
  Widget build(BuildContext context) {
    // Create notification repositories here since we have prefs
    final dioClient = DioClient(prefs);
    final notificationRepository = NotificationRepositoryImpl(
      NotificationRemoteDataSourceImpl(dioClient),
    );
    final reminderRepository = BookingReminderRepositoryImpl(
      BookingReminderRemoteDataSourceImpl(dioClient),
    );

    // Notification use cases
    final getNotificationsUseCase = GetNotificationsUseCase(
      notificationRepository,
    );
    final markNotificationReadUseCase = MarkNotificationReadUseCase(
      notificationRepository,
    );
    final markAllNotificationsReadUseCase = MarkAllNotificationsReadUseCase(
      notificationRepository,
    );
    final deleteNotificationUseCase = DeleteNotificationUseCase(
      notificationRepository,
    );
    final deleteAllNotificationsUseCase = DeleteAllNotificationsUseCase(
      notificationRepository,
    );

    // Reminder use cases
    final getUpcomingRemindersUseCase = GetUpcomingRemindersUseCase(
      reminderRepository,
    );
    
    return MultiBlocProvider(
      providers: [
        BlocProvider<ThemeCubit>(
          create: (context) => ThemeCubit(prefs),
        ),
        BlocProvider<AuthCubit>(
          create: (context) => AuthCubit(authRepository)..checkAuthStatus(),
        ),
        BlocProvider<BookingCubit>(
          create: (context) => BookingCubit(bookingRepository),
        ),
        BlocProvider<AdminBookingCubit>(
          create: (context) => AdminBookingCubit(adminBookingRepository),
        ),
        BlocProvider<AdminServiceCubit>(
          create: (context) => AdminServiceCubit(adminServiceRepository),
        ),
        BlocProvider<AdminUserCubit>(
          create: (context) => AdminUserCubit(adminUserRepository),
        ),
        BlocProvider<UserServiceCubit>(
          create: (context) => UserServiceCubit(userServiceRepository),
        ),
        BlocProvider<NotificationCubit>(
          create: (context) => NotificationCubit(
            getNotificationsUseCase: getNotificationsUseCase,
            markNotificationReadUseCase: markNotificationReadUseCase,
            markAllNotificationsReadUseCase: markAllNotificationsReadUseCase,
            deleteNotificationUseCase: deleteNotificationUseCase,
            deleteAllNotificationsUseCase: deleteAllNotificationsUseCase,
          ),
        ),
        BlocProvider<ReminderCubit>(
          create: (context) => ReminderCubit(
            getUpcomingRemindersUseCase,
          ),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return ScreenUtilInit(
            designSize: const Size(375, 812),
            minTextAdapt: true,
            splitScreenMode: true,
            builder: (context, child) {
              return MaterialApp(
                title: 'نظام الحجوزات',
                debugShowCheckedModeBanner: false,
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: themeMode,
                locale: const Locale('ar'),
                supportedLocales: const [Locale('ar')],
                localizationsDelegates: const [
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                onGenerateRoute: AppRoutes.generateRoute,
                builder: (context, widget) {
                  return Directionality(
                    textDirection: TextDirection.rtl,
                    child: widget!,
                  );
                },
                home: const SplashPage(),
              );
            },
          );
        },
      ),
    );
  }
}
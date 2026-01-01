import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'bloc/service_bloc.dart';
import 'bloc/client_bloc.dart';
import 'database/database_helper.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => ServiceBloc(
            databaseHelper: DatabaseHelper.instance,
          ),
        ),
        BlocProvider(
          create: (context) => ClientBloc(
            databaseHelper: DatabaseHelper.instance,
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Service Tracker',
        debugShowCheckedModeBanner: false,
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('en', 'US'), // English
        ],
        locale: const Locale('en', 'US'),
        localeResolutionCallback: (locale, supportedLocales) {
          return const Locale('en', 'US');
        },
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
          appBarTheme: const AppBarTheme(
            centerTitle: true,
            elevation: 0,
          ),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}

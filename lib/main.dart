// main.dart
import 'package:coworkingspacebooking/application/bookingevent.dart';
import 'package:coworkingspacebooking/application/spacebloc.dart';
import 'package:coworkingspacebooking/application/spaceevent.dart';
import 'package:coworkingspacebooking/core/spacerepo/spaceRepo.dart';
import 'package:coworkingspacebooking/presentation/home.dart';
import 'package:coworkingspacebooking/presentation/mapscreen.dart';
import 'package:coworkingspacebooking/presentation/mybooking.dart';
import 'package:coworkingspacebooking/presentation/notificationscreen.dart';
import 'package:coworkingspacebooking/presentation/splash.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:intl/intl.dart';

// import 'core/spacerepo/spacerepo.dart' hide SpaceRepository, BookingRepository;

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => SpaceBloc(
            spaceRepository: SpaceRepository(),
          )..add(FetchSpaces()),
        ),
        BlocProvider(
          create: (context) => BookingBloc(
            bookingRepository: BookingRepository(),
          )..add(LoadBookings()),
        ),
      ],
      child: MaterialApp(
        title: 'CoWork',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.indigo,
          colorScheme: ColorScheme.light(
            primary: Colors.indigo,
            secondary: Colors.tealAccent[400]!,
          ),
          appBarTheme: AppBarTheme(
            elevation: 0,
            centerTitle: true,
            backgroundColor: Colors.white,
            iconTheme: IconThemeData(color: Colors.indigo),
            titleTextStyle: TextStyle(
              color: Colors.indigo,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        home: SplashScreen(),
        routes: {
          '/home': (context) => HomeScreen(),
          '/map': (context) => MapScreen(),
          '/bookings': (context) => MyBookingsScreen(),
          '/notifications': (context) => NotificationsScreen(),
        },
      ),
    );
  }
}
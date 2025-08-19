// ui/screens/my_bookings_screen.dart
import 'package:coworkingspacebooking/application/bookingState.dart';
import 'package:coworkingspacebooking/application/bookingevent.dart';
import 'package:coworkingspacebooking/application/spacebloc.dart';
import 'package:coworkingspacebooking/domain/domain/spacemodel.dart';
import 'package:coworkingspacebooking/presentation/bookingcard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocBuilder, ReadContext;

class MyBookingsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text('My Bookings'),
          bottom: TabBar(
            tabs: [
              Tab(text: 'Upcoming'),
              Tab(text: 'Completed'),
            ],
          ),
        ),
        body: BlocBuilder<BookingBloc, BookingState>(
          builder: (context, state) {
            if (state is BookingLoading) {
              return Center(child: CircularProgressIndicator());
            } else if (state is BookingError) {
              return Center(child: Text(state.message));
            } else if (state is BookingsLoaded) {
              final upcoming = state.bookings.where((b) => b.isUpcoming).toList();
              final completed = state.bookings.where((b) => !b.isUpcoming).toList();

              return TabBarView(
                children: [
                  _buildBookingsList(upcoming, context),
                  _buildBookingsList(completed, context),
                ],
              );
            }
            return SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildBookingsList(List<Booking> bookings, BuildContext context) {
    if (bookings.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.work_outline, size: 50, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'No bookings found',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        context.read<BookingBloc>().add(LoadBookings());
      },
      child: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: bookings.length,
        itemBuilder: (context, index) {
          final booking = bookings[index];
          return BookingCard(booking: booking);
        },
      ),
    );
  }
}
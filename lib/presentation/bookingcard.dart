// ui/widgets/booking_card.dart
import 'package:coworkingspacebooking/application/bookingevent.dart';
import 'package:coworkingspacebooking/application/spacebloc.dart';
import 'package:coworkingspacebooking/domain/domain/spacemodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class BookingCard extends StatelessWidget {
  final Booking booking;

  const BookingCard({required this.booking});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  booking.spaceName,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Chip(
                  label: Text(
                    '\$${booking.totalPrice.toStringAsFixed(2)}',
                    style: TextStyle(color: Colors.white),
                  ),
                  backgroundColor: Colors.teal,
                ),
              ],
            ),
            SizedBox(height: 8),
            Text(
              '${DateFormat.yMMMMd().format(booking.date)} • ${booking.time.format(context)}',
              style: TextStyle(color: Colors.grey),
            ),
            SizedBox(height: 8),
            Text(
              'Duration: ${booking.durationHours} hours',
              style: TextStyle(color: Colors.grey),
            ),
            SizedBox(height: 16),
            if (booking.isUpcoming)
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        context.read<BookingBloc>().add(CancelBooking(booking.id));
                      },
                      child: Text('Cancel Booking'),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
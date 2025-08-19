import 'package:coworkingspacebooking/domain/domain/spacemodel.dart';

abstract class BookingEvent {}

class LoadBookings extends BookingEvent {}

class CreateBooking extends BookingEvent {
  final Booking booking;

  CreateBooking(this.booking);
}

class CancelBooking extends BookingEvent {
  final String bookingId;

  CancelBooking(this.bookingId);
}
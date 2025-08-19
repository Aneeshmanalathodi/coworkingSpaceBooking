import 'package:coworkingspacebooking/domain/domain/spacemodel.dart';

abstract class BookingState {}

class BookingInitial extends BookingState {}

class BookingLoading extends BookingState {}

class BookingsLoaded extends BookingState {
  final List<Booking> bookings;

  BookingsLoaded(this.bookings);
}

class BookingCreated extends BookingState {
  final Booking booking;

  BookingCreated(this.booking);
}

class BookingError extends BookingState {
  final String message;

  BookingError(this.message);
}
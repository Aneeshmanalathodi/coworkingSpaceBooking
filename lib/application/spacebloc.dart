// blocs/space/space_bloc.dart
import 'package:coworkingspacebooking/application/bookingState.dart';
import 'package:coworkingspacebooking/application/bookingevent.dart';
import 'package:coworkingspacebooking/application/spaceState.dart';
import 'package:coworkingspacebooking/application/spaceevent.dart';
import 'package:coworkingspacebooking/core/spacerepo/spaceRepo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SpaceBloc extends Bloc<SpaceEvent, SpaceState> {
  final SpaceRepository spaceRepository;

  SpaceBloc({required this.spaceRepository}) : super(SpaceInitial()) {
    on<FetchSpaces>((event, emit) async {
      emit(SpaceLoading());
      try {
        final spaces = await spaceRepository.getSpaces(
          searchQuery: event.searchQuery,
          cityFilter: event.cityFilter,
          maxPrice: event.maxPrice,
        );
        emit(SpaceLoaded(spaces));
      } catch (e) {
        emit(SpaceError(e.toString()));
      }
    });
  }
}

// blocs/booking/booking_bloc.dart
class BookingBloc extends Bloc<BookingEvent, BookingState> {
  final BookingRepository bookingRepository;

  BookingBloc({required this.bookingRepository}) : super(BookingInitial()) {
    on<LoadBookings>((event, emit) async {
      emit(BookingLoading());
      try {
        final bookings = await bookingRepository.getUserBookings();
        emit(BookingsLoaded(bookings));
      } catch (e) {
        emit(BookingError(e.toString()));
      }
    });

    on<CreateBooking>((event, emit) async {
      emit(BookingLoading());
      try {
        final newBooking = await bookingRepository.createBooking(event.booking);
        emit(BookingCreated(newBooking));
      } catch (e) {
        emit(BookingError(e.toString()));
      }
    });

    on<CancelBooking>((event, emit) async {
      emit(BookingLoading());
      try {
        await bookingRepository.cancelBooking(event.bookingId);
        final bookings = await bookingRepository.getUserBookings();
        emit(BookingsLoaded(bookings));
      } catch (e) {
        emit(BookingError(e.toString()));
      }
    });
  }
}
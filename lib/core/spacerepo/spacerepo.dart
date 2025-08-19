// repositories/space_repository.dart
import 'package:coworkingspacebooking/domain/domain/spacemodel.dart';

class SpaceRepository {
  Future<List<Space>> getSpaces({
    String? searchQuery,
    String? cityFilter,
    double? maxPrice,
  }) async {
    // Simulate network delay
    await Future.delayed(Duration(milliseconds: 500));

    final mockSpaces = [
      Space(
        id: '1',
        name: 'Tech Hub Central',
        city: 'New York',
        pricePerHour: 15.0,
        address: '123 Tech Street',
        description: 'Modern coworking space with high-speed internet and meeting rooms.',
        amenities: ['WiFi', 'Meeting Rooms', 'Coffee', 'Printers'],
        operatingHours: {
          'Monday': '8:00 AM - 8:00 PM',
          'Tuesday': '8:00 AM - 8:00 PM',
          'Wednesday': '8:00 AM - 8:00 PM',
          'Thursday': '8:00 AM - 8:00 PM',
          'Friday': '8:00 AM - 6:00 PM',
          'Saturday': '9:00 AM - 5:00 PM',
          'Sunday': 'Closed',
        },
        latitude: 40.7128,
        longitude: -74.0060,
        imageUrl: 'https://images.unsplash.com/photo-1497366811353-6870744d04b2',
      ),
      // Add more mock spaces
    ];

    var filtered = mockSpaces;
    
    if (searchQuery != null && searchQuery.isNotEmpty) {
      filtered = filtered.where((space) => 
          space.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
          space.city.toLowerCase().contains(searchQuery.toLowerCase()))
          .toList();
    }
    
    if (cityFilter != null) {
      filtered = filtered.where((space) => space.city == cityFilter).toList();
    }
    
    if (maxPrice != null) {
      filtered = filtered.where((space) => space.pricePerHour <= maxPrice).toList();
    }

    return filtered;
  }
}

// repositories/booking_repository.dart
class BookingRepository {
  final List<Booking> _bookings = [];

  Future<List<Booking>> getUserBookings() async {
    await Future.delayed(Duration(milliseconds: 300));
    return _bookings;
  }

  Future<Booking> createBooking(Booking booking) async {
    await Future.delayed(Duration(milliseconds: 500));
    final newBooking = booking.copyWith(id: DateTime.now().millisecondsSinceEpoch.toString());
    _bookings.add(newBooking);
    return newBooking;
  }

  Future<void> cancelBooking(String bookingId) async {
    await Future.delayed(Duration(milliseconds: 300));
    _bookings.removeWhere((booking) => booking.id == bookingId);
  }
}
// models/space_model.dart
import 'package:flutter/material.dart';

class Space {
  final String id;
  final String name;
  final String city;
  final String address;
  final double pricePerHour;
  final String description;
  final List<String> amenities;
  final Map<String, String> operatingHours;
  final double latitude;
  final double longitude;
  final String imageUrl;

  Space({
    required this.id,
    required this.name,
    required this.city,
    required this.address,
    required this.pricePerHour,
    required this.description,
    required this.amenities,
    required this.operatingHours,
    required this.latitude,
    required this.longitude,
    required this.imageUrl,
  });
}

// models/booking_model.dart
class Booking {
  final String id;
  final String spaceId;
  final String spaceName;
  final DateTime date;
  final TimeOfDay time;
  final int durationHours;
  final double totalPrice;
  final DateTime createdAt;
  final bool isCancelled;

  bool get isUpcoming => date.isAfter(DateTime.now()) && !isCancelled;

  Booking({
    required this.id,
    required this.spaceId,
    required this.spaceName,
    required this.date,
    required this.time,
    required this.durationHours,
    required this.totalPrice,
    DateTime? createdAt,
    this.isCancelled = false,
  }) : createdAt = createdAt ?? DateTime.now();

  Booking copyWith({
    String? id,
    String? spaceId,
    String? spaceName,
    DateTime? date,
    TimeOfDay? time,
    int? durationHours,
    double? totalPrice,
    DateTime? createdAt,
    bool? isCancelled,
  }) {
    return Booking(
      id: id ?? this.id,
      spaceId: spaceId ?? this.spaceId,
      spaceName: spaceName ?? this.spaceName,
      date: date ?? this.date,
      time: time ?? this.time,
      durationHours: durationHours ?? this.durationHours,
      totalPrice: totalPrice ?? this.totalPrice,
      createdAt: createdAt ?? this.createdAt,
      isCancelled: isCancelled ?? this.isCancelled,
    );
  }
}
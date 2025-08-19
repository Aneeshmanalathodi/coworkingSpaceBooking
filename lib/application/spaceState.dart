import 'package:coworkingspacebooking/domain/domain/spacemodel.dart';

abstract class SpaceState {}

class SpaceInitial extends SpaceState {}

class SpaceLoading extends SpaceState {}

class SpaceLoaded extends SpaceState {
  final List<Space> spaces;

  SpaceLoaded(this.spaces);
}

class SpaceError extends SpaceState {
  final String message;

  SpaceError(this.message);
}
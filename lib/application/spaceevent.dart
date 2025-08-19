abstract class SpaceEvent {}

class FetchSpaces extends SpaceEvent {
  final String? searchQuery;
  final String? cityFilter;
  final double? maxPrice;

  FetchSpaces({this.searchQuery, this.cityFilter, this.maxPrice});
}
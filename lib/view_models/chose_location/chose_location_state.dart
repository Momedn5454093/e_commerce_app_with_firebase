part of 'chose_location_cubit.dart';

sealed class ChoseLocationState {
  const ChoseLocationState();
}

final class ChoseLocationInitial extends ChoseLocationState {}

final class FetchingLocations extends ChoseLocationState {}

final class FetchedLocations extends ChoseLocationState {
  final List<LocationItemModel> locations;

  const FetchedLocations({required this.locations});
}

final class FetchLocationsFailure extends ChoseLocationState {
  final String errorMessage;

  const FetchLocationsFailure({required this.errorMessage});
}

final class AddingLocations extends ChoseLocationState {}

final class AddedLocations extends ChoseLocationState {}

final class LocationsAddedFailure extends ChoseLocationState {
  final String errorMessage;

  const LocationsAddedFailure({required this.errorMessage});
}
final class LocationChosen extends ChoseLocationState
{
  final LocationItemModel location;
  const LocationChosen({required this.location});
}
final class LocationConfirmedLoaded extends ChoseLocationState {}
final class LocationConfirmedLoading extends ChoseLocationState {}
final class LocationConfirmedFailure extends ChoseLocationState
{
  final String errorMessage;
  const LocationConfirmedFailure({required this.errorMessage});
}
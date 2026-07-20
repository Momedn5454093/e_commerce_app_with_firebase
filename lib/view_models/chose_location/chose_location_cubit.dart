import 'package:e_commerce_app/models/location_item_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'chose_location_state.dart';

class ChoseLocationCubit extends Cubit<ChoseLocationState> {
  ChoseLocationCubit() : super(ChoseLocationInitial());
    String selectedLocation =dummyLocations.first.id;

  void fetchLocations() {
    emit(FetchingLocations());
    Future.delayed(const Duration(seconds: 2), () {
      emit(FetchedLocations(locations: dummyLocations));
    });
  }
  void addLocations(String location)
  {
    emit(AddingLocations());
    Future.delayed(const Duration(seconds: 1), () {
      final splitLocation  = location.split('-');
      final city = splitLocation[0];
      final country = splitLocation[1];
     final locationItem = LocationItemModel(id:DateTime.now().toIso8601String(), city: city, country: country);
      dummyLocations.add(locationItem);
      emit(AddedLocations());
      emit(FetchedLocations(locations: dummyLocations));
    });
  }
  void selectLocation(String id)
  {
    selectedLocation = id;
    final chosenLocation = dummyLocations.firstWhere((location) => location.id == selectedLocation);
    emit(LocationChosen(location: chosenLocation));


  }
  void confirmLocation()
  {
    emit(LocationConfirmedLoading());
    Future.delayed(const Duration(seconds: 1), () {
      emit(LocationConfirmedLoaded());
      var chosenLocation = dummyLocations.firstWhere((location) => location.id == selectedLocation);
      var previousLocation = dummyLocations.firstWhere((location) => location.isChosen,orElse: () => dummyLocations.first);
      previousLocation = previousLocation.copyWith(isChosen: false);
      chosenLocation = chosenLocation.copyWith(isChosen: true);
      final previousIndex =dummyLocations.indexWhere((location) => location.id == previousLocation.id);
      final chosenIndex = dummyLocations.indexWhere((location) => location.id == chosenLocation.id);
      dummyLocations[previousIndex] = previousLocation;
      dummyLocations[chosenIndex] = chosenLocation;
      emit(LocationConfirmedLoaded());

    });
  }


}

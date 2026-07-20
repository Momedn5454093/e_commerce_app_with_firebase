import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commerce_app/views/widgets/main_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../utilies/app_colors.dart';
import '../../view_models/chose_location/chose_location_cubit.dart';
import '../widgets/location_item_widget.dart';

class ChoseLocationPage extends StatefulWidget {
  const ChoseLocationPage({super.key});

  @override
  State<ChoseLocationPage> createState() => _ChoseLocationPageState();
}

class _ChoseLocationPageState extends State<ChoseLocationPage> {
  final TextEditingController _locationController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<ChoseLocationCubit>(context);
    return Scaffold(
      appBar: AppBar(title: const Text("Address")),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 8.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "chose your address",
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16.0),
                Text(
                  "let's find and unforgettable event chose a location below to get started",
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge!.copyWith(color: AppColors.grey),
                ),
                const SizedBox(height: 36.0),
                TextField(
                  controller: _locationController,
                  decoration: InputDecoration(
                    suffixIcon:
                        BlocConsumer<ChoseLocationCubit, ChoseLocationState>(
                          bloc: cubit,
                          buildWhen: (previous, current) =>
                              current is AddedLocations ||
                              current is AddingLocations ||
                              current is LocationsAddedFailure,
                          listenWhen: (previous, current) =>
                              current is AddedLocations || current is LocationConfirmedLoaded,
                          listener: (context, state) {
                            if (state is AddedLocations) {
                              _locationController.clear();
                            }else if(state is LocationConfirmedLoaded)
                            {
                              Navigator.pop(context);
                            }
                          },
                          builder: (context, state) {
                            if (state is AddingLocations) {
                              return Center(
                                child: CircularProgressIndicator.adaptive(
                                  backgroundColor: AppColors.grey,
                                ),
                              );
                            }
                            return IconButton(
                              onPressed: () {
                                if (_locationController.text.isNotEmpty) {
                                  cubit.addLocations(_locationController.text);
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(" enter your location"),
                                    ),
                                  );
                                }
                              },
                              icon: Icon(Icons.add),
                            );
                          },
                        ),
                    prefixIcon: Icon(Icons.location_city_outlined),
                    hintText: "enter your location city-country",
                    filled: true,
                    fillColor: AppColors.grey4,
                    suffixIconColor: AppColors.grey,
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16.0),
                      borderSide: BorderSide(color: AppColors.red),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16.0),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 34.0),
                Text(
                  "select location",
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge!.copyWith(color: AppColors.grey),
                ),
                const SizedBox(height: 16.0),
                BlocBuilder<ChoseLocationCubit, ChoseLocationState>(
                  bloc: cubit,
                  buildWhen: (previous, current) =>
                      current is FetchedLocations ||
                      current is FetchingLocations ||
                      current is FetchLocationsFailure,
                  builder: (context, state) {
                    if (state is FetchingLocations) {
                      return Center(
                        child: CircularProgressIndicator.adaptive(),
                      );
                    } else if (state is FetchedLocations) {
                      final locations = state.locations;
                      return ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: locations.length,
                        itemBuilder: (context, index) {
                          final location = locations[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16.0),
                            child:
                                BlocBuilder<
                                  ChoseLocationCubit,
                                  ChoseLocationState
                                >(
                                  bloc: cubit,
                                  buildWhen: (previous, current) =>
                                      current is LocationChosen,
                                  builder: (context, state) {
                                    if (state is LocationChosen) {
                                      final chosenLocation = state.location;
                                      return LocationItemWidget(
                                        location: location,
                                        onTap: () {},
                                        borderColor:
                                            location.id == chosenLocation.id
                                            ? AppColors.primary
                                            : AppColors.grey,
                                      );
                                    }

                                    return LocationItemWidget(
                                      location: location,
                                      onTap: () {},
                                    );
                                  },
                                ),
                          );
                        },
                      );
                    } else if (state is FetchLocationsFailure) {
                      return Center(child: Text(state.errorMessage));
                    } else {
                      return SizedBox.shrink();
                    }
                  },
                ),
                const SizedBox(height: 16.0),
                BlocBuilder<ChoseLocationCubit, ChoseLocationState>(
                  bloc: cubit,
                  buildWhen: (previous, current) =>
                      current is LocationConfirmedLoaded ||
                      current is LocationConfirmedLoading ||
                      current is LocationConfirmedFailure,
                  builder: (context, state) {
                    if (state is LocationConfirmedLoading) {
                      return MainButton(
                        isLoading: true,
                      );

                    } else if (state is LocationConfirmedLoaded) {
                      return MainButton(
                        text: "confirm address ",
                        onTap: () {
                          cubit.confirmLocation();
                        },
                      );
                    } else if (state is LocationConfirmedFailure) {
                      return Center(child: Text(state.errorMessage));
                    } else {
                      return SizedBox.shrink();
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

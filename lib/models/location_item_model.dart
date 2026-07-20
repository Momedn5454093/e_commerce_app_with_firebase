class LocationItemModel {
  final String id;
  final String city;
  final String country;
  final String? imgUrl;
  final bool isChosen;


  LocationItemModel({
    required this.id,
    required this.city,
    required this.country,
    this.imgUrl =
        'https://tse4.mm.bing.net/th/id/OIP.vAyOamFdqAYIx2ACGsT-cQHaFh?rs=1&pid=ImgDetMain&o=7&rm=3',
    this.isChosen = false,
  });
  LocationItemModel copyWith({
    String? id,
    String? city,
    String? country,
    String? imgUrl,
    bool? isChosen,
  }) {
    return LocationItemModel(
      id: id ?? this.id,
      city: city ?? this.city,
      country: country ?? this.country,
      imgUrl: imgUrl ?? this.imgUrl,
      isChosen: isChosen ?? this.isChosen,
    );
  }
}

List<LocationItemModel> dummyLocations = [
  LocationItemModel(id: "1", city: "New York", country: "USA"),
  LocationItemModel(id: "2", city: "Paris", country: "France"),
  LocationItemModel(id: "3", city: "Tokyo", country: "Japan"),
];

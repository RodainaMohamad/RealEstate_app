class Property {
  final String id;
  final String title;
  final String? titleAr;
  final String location;
  final String? locationAr;
  final String category;
  final String imageUrl;
  final int bedrooms;
  final int areaSqm;
  final int priceUsd;
  final bool isFavorite;

  const Property({
    required this.id,
    required this.title,
    this.titleAr,
    required this.location,
    this.locationAr,
    required this.category,
    required this.imageUrl,
    required this.bedrooms,
    required this.areaSqm,
    required this.priceUsd,
    this.isFavorite = false,
  });
}

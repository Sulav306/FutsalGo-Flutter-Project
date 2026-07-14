/// A single court/venue, e.g. "Main Arena" or "Arena Alpha".
class CourtModel {
  final String id;
  final String name;
  final String location;
  final String imageUrl;
  final double pricePerHour;
  final double rating;
  final int reviewCount;
  final String courtSize; // e.g. "5x5"
  final bool isLive;
  final List<CourtFeature> features;

  const CourtModel({
    required this.id,
    required this.name,
    required this.location,
    required this.imageUrl,
    required this.pricePerHour,
    required this.rating,
    required this.reviewCount,
    required this.courtSize,
    this.isLive = false,
    this.features = const [],
  });
}

/// An amenity/feature chip shown on the Book a Slot page
/// (Indoor AC, Showers, Premium Parking, ...).
class CourtFeature {
  final String icon; // maps to an IconData in the widget layer
  final String title;
  final String subtitle;

  const CourtFeature({
    required this.icon,
    required this.title,
    required this.subtitle,
  });
}

enum BookingStatus { confirmed, pending, completed, cancelled }

class BookingModel {
  final String id;
  final String courtName;
  final String location;
  final String imageUrl;
  final double price;
  final DateTime date;
  final String timeRange;
  final BookingStatus status;
  final double? reviewRating; // set for completed/past matches

  const BookingModel({
    required this.id,
    required this.courtName,
    required this.location,
    required this.imageUrl,
    required this.price,
    required this.date,
    required this.timeRange,
    required this.status,
    this.reviewRating,
  });

  String get statusLabel {
    switch (status) {
      case BookingStatus.confirmed:
        return 'CONFIRMED';
      case BookingStatus.pending:
        return 'PENDING';
      case BookingStatus.completed:
        return 'COMPLETED';
      case BookingStatus.cancelled:
        return 'CANCELLED';
    }
  }
}

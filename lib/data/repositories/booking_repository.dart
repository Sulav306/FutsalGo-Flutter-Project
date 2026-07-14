import '../models/booking_model.dart';
import '../../core/constants/app_constants.dart';

class BookingRepository {
  Future<List<BookingModel>> getUpcomingBookings() async {
    await Future.delayed(AppConstants.mockNetworkDelay);
    return [
      BookingModel(
        id: 'bk_1',
        courtName: 'Neon Apex Arena',
        location: 'Downtown District, Sector 4',
        imageUrl: 'assets/images/neon_apex.jpg',
        price: 45,
        date: DateTime(2023, 10, 24),
        timeRange: '20:00 - 21:00',
        status: BookingStatus.confirmed,
      ),
      BookingModel(
        id: 'bk_2',
        courtName: 'The Hangar Ground',
        location: 'West Industrial Hub',
        imageUrl: 'assets/images/hangar.jpg',
        price: 38,
        date: DateTime(2023, 10, 26),
        timeRange: '18:00 - 19:00',
        status: BookingStatus.pending,
      ),
    ];
  }

  Future<List<BookingModel>> getPastBookings() async {
    await Future.delayed(AppConstants.mockNetworkDelay);
    return [
      BookingModel(
        id: 'bk_3',
        courtName: 'Thunder Court A',
        location: 'Downtown',
        imageUrl: 'assets/images/thunder_court.jpg',
        price: 40,
        date: DateTime(2023, 10, 12),
        timeRange: '19:00 - 20:00',
        status: BookingStatus.completed,
        reviewRating: 4.5,
      ),
      BookingModel(
        id: 'bk_4',
        courtName: 'Central Futsal Hub',
        location: 'Downtown',
        imageUrl: 'assets/images/central_hub.jpg',
        price: 50,
        date: DateTime(2023, 10, 5),
        timeRange: '17:00 - 18:00',
        status: BookingStatus.completed,
      ),
    ];
  }

  Future<void> cancelBooking(String id) async {
    await Future.delayed(AppConstants.mockNetworkDelay);
    // Real implementation would call the API/DB here.
  }
}

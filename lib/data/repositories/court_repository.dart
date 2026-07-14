import '../models/court_model.dart';
import '../../core/constants/app_constants.dart';

/// Data source for courts. Today this returns mock data; swap the
/// method bodies for real HTTP/Firebase calls later -- the
/// presentation layer never needs to change because it only depends
/// on this interface-shaped class.
class CourtRepository {
  Future<List<CourtModel>> getCourts() async {
    await Future.delayed(AppConstants.mockNetworkDelay);

    return const [
      CourtModel(
        id: 'court_1',
        name: 'Main Arena',
        location: 'Downtown',
        imageUrl: 'assets/images/main_arena.jpg',
        pricePerHour: 40,
        rating: 4.8,
        reviewCount: 96,
        courtSize: '5x5',
        isLive: true,
      ),
      CourtModel(
        id: 'court_2',
        name: 'The Warehouse',
        location: 'West Industrial Hub',
        imageUrl: 'assets/images/warehouse.jpg',
        pricePerHour: 35,
        rating: 4.6,
        reviewCount: 58,
        courtSize: '4x4',
      ),
      CourtModel(
        id: 'court_3',
        name: 'Arena Alpha',
        location: 'Downtown Sports Center',
        imageUrl: 'assets/images/arena_alpha.jpg',
        pricePerHour: 45,
        rating: 4.9,
        reviewCount: 124,
        courtSize: '5x5',
        isLive: true,
        features: [
          CourtFeature(icon: 'ac_unit', title: 'Indoor AC', subtitle: 'Full Climate Control'),
          CourtFeature(icon: 'shower', title: 'Showers', subtitle: 'Locker Rooms Avail.'),
          CourtFeature(icon: 'local_parking', title: 'Premium Parking', subtitle: 'Reserved slots for players in the main basement lot.'),
        ],
      ),
    ];
  }

  Future<CourtModel> getCourtById(String id) async {
    await Future.delayed(AppConstants.mockNetworkDelay);
    final courts = await getCourts();
    return courts.firstWhere(
          (c) => c.id == id,
      orElse: () => courts.first,
    );
  }
}

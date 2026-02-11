import 'package:blabla/model/ride/locations.dart';

import '../data/dummy_data.dart';
import '../model/ride/ride.dart';

////
///   This service handles:
///   - The list of available rides
///r
class RidesService {
  static List<Ride> allRides = fakeRides;

  // TODO Create a static method to filter rides by departure location
  static List<Ride> filterByDepature(Location departure) {
    return allRides
        .where((ride) => ride.departureLocation == departure).toList();
  }

  // TODO Create a static method to filter rides by number of requested seat

    static List<Ride> filterBySeatRequested(int seatRequested) {
    return allRides
        .where((ride) => ride.availableSeats >= seatRequested).toList();
  }
  // TODO Create a static method to filter : optional departure location, optional requested seat
  static List<Ride> filterBy({Location? departure, int? seatRequested}) {
    return allRides.where((ride) {
      if (departure != null && ride.departureLocation != departure) {
        return false;
      }
      if (seatRequested != null && ride.availableSeats < seatRequested) {
        return false;
      }
      return true;
    }).toList();
}

}

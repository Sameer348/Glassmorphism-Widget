import 'package:flutter/foundation.dart';

/// A city a user can pick for weather. Coordinates are public city-centre
/// positions, so choosing one shares nothing about where the user is.
@immutable
class Place {
  const Place(this.name, this.country, this.latitude, this.longitude);

  final String name;

  /// ISO 3166-1 alpha-2 country code.
  final String country;
  final double latitude;
  final double longitude;

  String get label => '$name, $country';
}

/// Offline list of major cities (compiled for Glassform; coordinates rounded
/// to two decimals, about 1 km). Searching it needs no network.
abstract final class Places {
  static List<Place> search(String query, {int limit = 40}) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return all.take(limit).toList();
    final starts = <Place>[];
    final contains = <Place>[];
    for (final place in all) {
      final name = place.name.toLowerCase();
      if (name.startsWith(q)) {
        starts.add(place);
      } else if (name.contains(q) || place.country.toLowerCase() == q) {
        contains.add(place);
      }
    }
    return [...starts, ...contains].take(limit).toList();
  }

  static const List<Place> all = [
    // Asia
    Place('Karachi', 'PK', 24.86, 67.01),
    Place('Lahore', 'PK', 31.55, 74.34),
    Place('Islamabad', 'PK', 33.69, 73.06),
    Place('Rawalpindi', 'PK', 33.60, 73.05),
    Place('Faisalabad', 'PK', 31.42, 73.08),
    Place('Multan', 'PK', 30.20, 71.47),
    Place('Peshawar', 'PK', 34.01, 71.58),
    Place('Quetta', 'PK', 30.18, 66.98),
    Place('Hyderabad', 'PK', 25.40, 68.37),
    Place('Sialkot', 'PK', 32.49, 74.53),
    Place('Delhi', 'IN', 28.61, 77.21),
    Place('Mumbai', 'IN', 19.08, 72.88),
    Place('Bengaluru', 'IN', 12.97, 77.59),
    Place('Kolkata', 'IN', 22.57, 88.36),
    Place('Chennai', 'IN', 13.08, 80.27),
    Place('Hyderabad', 'IN', 17.39, 78.49),
    Place('Ahmedabad', 'IN', 23.02, 72.57),
    Place('Pune', 'IN', 18.52, 73.86),
    Place('Jaipur', 'IN', 26.91, 75.79),
    Place('Dhaka', 'BD', 23.81, 90.41),
    Place('Kathmandu', 'NP', 27.72, 85.32),
    Place('Colombo', 'LK', 6.93, 79.86),
    Place('Kabul', 'AF', 34.56, 69.21),
    Place('Tashkent', 'UZ', 41.30, 69.24),
    Place('Almaty', 'KZ', 43.24, 76.89),
    Place('Tokyo', 'JP', 35.68, 139.69),
    Place('Osaka', 'JP', 34.69, 135.50),
    Place('Seoul', 'KR', 37.57, 126.98),
    Place('Busan', 'KR', 35.18, 129.08),
    Place('Beijing', 'CN', 39.90, 116.41),
    Place('Shanghai', 'CN', 31.23, 121.47),
    Place('Guangzhou', 'CN', 23.13, 113.26),
    Place('Shenzhen', 'CN', 22.54, 114.06),
    Place('Chengdu', 'CN', 30.57, 104.07),
    Place('Hong Kong', 'HK', 22.32, 114.17),
    Place('Taipei', 'TW', 25.03, 121.57),
    Place('Bangkok', 'TH', 13.76, 100.50),
    Place('Hanoi', 'VN', 21.03, 105.85),
    Place('Ho Chi Minh City', 'VN', 10.82, 106.63),
    Place('Kuala Lumpur', 'MY', 3.14, 101.69),
    Place('Singapore', 'SG', 1.35, 103.82),
    Place('Jakarta', 'ID', -6.21, 106.85),
    Place('Manila', 'PH', 14.60, 120.98),
    // Middle East
    Place('Dubai', 'AE', 25.20, 55.27),
    Place('Abu Dhabi', 'AE', 24.45, 54.38),
    Place('Doha', 'QA', 25.29, 51.53),
    Place('Riyadh', 'SA', 24.71, 46.68),
    Place('Jeddah', 'SA', 21.49, 39.19),
    Place('Mecca', 'SA', 21.39, 39.86),
    Place('Kuwait City', 'KW', 29.38, 47.99),
    Place('Muscat', 'OM', 23.59, 58.41),
    Place('Manama', 'BH', 26.23, 50.59),
    Place('Tehran', 'IR', 35.69, 51.39),
    Place('Baghdad', 'IQ', 33.32, 44.37),
    Place('Amman', 'JO', 31.95, 35.93),
    Place('Beirut', 'LB', 33.89, 35.50),
    Place('Jerusalem', 'IL', 31.77, 35.21),
    Place('Istanbul', 'TR', 41.01, 28.98),
    Place('Ankara', 'TR', 39.93, 32.86),
    // Europe
    Place('London', 'GB', 51.51, -0.13),
    Place('Manchester', 'GB', 53.48, -2.24),
    Place('Birmingham', 'GB', 52.49, -1.89),
    Place('Edinburgh', 'GB', 55.95, -3.19),
    Place('Dublin', 'IE', 53.35, -6.26),
    Place('Paris', 'FR', 48.86, 2.35),
    Place('Lyon', 'FR', 45.76, 4.84),
    Place('Marseille', 'FR', 43.30, 5.37),
    Place('Brussels', 'BE', 50.85, 4.35),
    Place('Amsterdam', 'NL', 52.37, 4.90),
    Place('Berlin', 'DE', 52.52, 13.40),
    Place('Hamburg', 'DE', 53.55, 9.99),
    Place('Munich', 'DE', 48.14, 11.58),
    Place('Frankfurt', 'DE', 50.11, 8.68),
    Place('Zurich', 'CH', 47.38, 8.54),
    Place('Geneva', 'CH', 46.20, 6.14),
    Place('Vienna', 'AT', 48.21, 16.37),
    Place('Prague', 'CZ', 50.08, 14.44),
    Place('Warsaw', 'PL', 52.23, 21.01),
    Place('Budapest', 'HU', 47.50, 19.04),
    Place('Bucharest', 'RO', 44.43, 26.10),
    Place('Athens', 'GR', 37.98, 23.73),
    Place('Rome', 'IT', 41.90, 12.50),
    Place('Milan', 'IT', 45.46, 9.19),
    Place('Naples', 'IT', 40.85, 14.27),
    Place('Madrid', 'ES', 40.42, -3.70),
    Place('Barcelona', 'ES', 41.39, 2.17),
    Place('Valencia', 'ES', 39.47, -0.38),
    Place('Seville', 'ES', 37.39, -5.98),
    Place('Lisbon', 'PT', 38.72, -9.14),
    Place('Porto', 'PT', 41.15, -8.61),
    Place('Copenhagen', 'DK', 55.68, 12.57),
    Place('Oslo', 'NO', 59.91, 10.75),
    Place('Bergen', 'NO', 60.39, 5.32),
    Place('Stockholm', 'SE', 59.33, 18.07),
    Place('Helsinki', 'FI', 60.17, 24.94),
    Place('Reykjavik', 'IS', 64.15, -21.94),
    Place('Kyiv', 'UA', 50.45, 30.52),
    Place('Moscow', 'RU', 55.76, 37.62),
    // Africa
    Place('Cairo', 'EG', 30.04, 31.24),
    Place('Casablanca', 'MA', 33.57, -7.59),
    Place('Marrakesh', 'MA', 31.63, -7.98),
    Place('Algiers', 'DZ', 36.75, 3.06),
    Place('Tunis', 'TN', 36.81, 10.18),
    Place('Lagos', 'NG', 6.52, 3.38),
    Place('Abuja', 'NG', 9.08, 7.40),
    Place('Accra', 'GH', 5.60, -0.19),
    Place('Dakar', 'SN', 14.72, -17.47),
    Place('Addis Ababa', 'ET', 9.03, 38.74),
    Place('Nairobi', 'KE', -1.29, 36.82),
    Place('Dar es Salaam', 'TZ', -6.79, 39.21),
    Place('Kampala', 'UG', 0.35, 32.58),
    Place('Kinshasa', 'CD', -4.44, 15.27),
    Place('Johannesburg', 'ZA', -26.20, 28.05),
    Place('Cape Town', 'ZA', -33.92, 18.42),
    // Americas
    Place('New York', 'US', 40.71, -74.01),
    Place('Los Angeles', 'US', 34.05, -118.24),
    Place('Chicago', 'US', 41.88, -87.63),
    Place('Houston', 'US', 29.76, -95.37),
    Place('Phoenix', 'US', 33.45, -112.07),
    Place('Philadelphia', 'US', 39.95, -75.17),
    Place('San Antonio', 'US', 29.42, -98.49),
    Place('San Diego', 'US', 32.72, -117.16),
    Place('Dallas', 'US', 32.78, -96.80),
    Place('San Francisco', 'US', 37.77, -122.42),
    Place('Seattle', 'US', 47.61, -122.33),
    Place('Denver', 'US', 39.74, -104.99),
    Place('Boston', 'US', 42.36, -71.06),
    Place('Washington', 'US', 38.91, -77.04),
    Place('Atlanta', 'US', 33.75, -84.39),
    Place('Miami', 'US', 25.76, -80.19),
    Place('Las Vegas', 'US', 36.17, -115.14),
    Place('Honolulu', 'US', 21.31, -157.86),
    Place('Toronto', 'CA', 43.65, -79.38),
    Place('Montreal', 'CA', 45.50, -73.57),
    Place('Vancouver', 'CA', 49.28, -123.12),
    Place('Calgary', 'CA', 51.05, -114.07),
    Place('Ottawa', 'CA', 45.42, -75.70),
    Place('Mexico City', 'MX', 19.43, -99.13),
    Place('Guadalajara', 'MX', 20.66, -103.35),
    Place('Monterrey', 'MX', 25.69, -100.32),
    Place('Havana', 'CU', 23.11, -82.37),
    Place('Bogotá', 'CO', 4.71, -74.07),
    Place('Medellín', 'CO', 6.24, -75.58),
    Place('Lima', 'PE', -12.05, -77.04),
    Place('Quito', 'EC', -0.18, -78.47),
    Place('Caracas', 'VE', 10.48, -66.90),
    Place('Santiago', 'CL', -33.45, -70.67),
    Place('Buenos Aires', 'AR', -34.60, -58.38),
    Place('Montevideo', 'UY', -34.90, -56.16),
    Place('São Paulo', 'BR', -23.55, -46.63),
    Place('Rio de Janeiro', 'BR', -22.91, -43.17),
    Place('Brasília', 'BR', -15.79, -47.88),
    // Oceania
    Place('Sydney', 'AU', -33.87, 151.21),
    Place('Melbourne', 'AU', -37.81, 144.96),
    Place('Brisbane', 'AU', -27.47, 153.03),
    Place('Perth', 'AU', -31.95, 115.86),
    Place('Adelaide', 'AU', -34.93, 138.60),
    Place('Auckland', 'NZ', -36.85, 174.76),
    Place('Wellington', 'NZ', -41.29, 174.78),
  ];
}

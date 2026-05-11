/// Central location for all application-wide constants.
/// Keeps configuration values out of business logic.
class AppConstants {
  AppConstants._(); // prevent instantiation

  // ── Supabase ──────────────────────────────────────────────────────────────
  // Credentials have been moved to .env for security.
  // Use flutter_dotenv: dotenv.env['SUPABASE_URL']


  // ── Google Maps ───────────────────────────────────────────────────────────
  static const String googleMapsApiKey = 'AIzaSyBops6PmMjo1W8CdbcSSim77BVKD6yrJlA';

  // ── Map Defaults ──────────────────────────────────────────────────────────
  /// Default zoom when the map first centres on the user's location.
  static const double defaultMapZoom = 16.5;

  /// Fallback coordinates (Bengaluru, India) shown while location loads.
  static const double fallbackLat = 12.9716;
  static const double fallbackLng = 77.5946;

  // ── UI ────────────────────────────────────────────────────────────────────
  static const String appTitle = 'Crop Stubble';

  // ── Biomass Pricing (₹ per tonne) ─────────────────────────────────────────
  static const Map<String, double> biomassRates = {
    'Rice Straw': 2500,
    'Wheat Straw': 3000,
    'Sugarcane Trash': 1800,
    'Maize Residue': 2800,
    'Cotton Stalk': 4000,
    'Soybean Residue': 2200,
  };

  // ── Handling Costs (₹ per tonne) ──────────────────────────────────────────
  static const Map<String, double> handlingCosts = {
    'Rice Straw': 400,
    'Wheat Straw': 350,
    'Sugarcane Trash': 500,
    'Cotton Stalk': 600,
    'Maize Residue': 450,
    'Soybean Residue': 300,
  };

  // ── Residue Factors (tonnes per acre) ─────────────────────────────────────
  static const Map<String, double> residueFactors = {
    'Rice Straw': 2.0,
    'Wheat Straw': 1.5,
    'Sugarcane Trash': 4.5,
    'Cotton Stalk': 1.2,
    'Maize Residue': 2.5,
    'Soybean Residue': 1.0,
  };

  // ── Logistics ─────────────────────────────────────────────────────────────
  static const double transportRatePerKm = 18.0;
  static const double platformFeePercent = 0.03; // 3%

  // ── Static Industry Location (For MVP) ──────────────────────────────────
  // Example: A processing plant near Chandigarh
  static const double demoIndustryLat = 30.7333;
  static const double demoIndustryLng = 76.7794;
}

abstract interface class Fillable {
  Future<void> fillByCountry(String countryCode);

  Future<void> fillByCountryAndProvince(String country, String stateOrProvince);

  Future<void> fillByCountryProvinceAndCity(
    String country,
    String stateOrProvince,
    String city,
  );
}

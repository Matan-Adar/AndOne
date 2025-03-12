import 'package:and_one/models/country.dart';
import 'package:and_one/services/api_service.dart';
import 'package:get/get.dart';

class CustomCountriesSearchController extends GetxController {
  var allCountries = <Country>[].obs;
  var filteredCountries = <Country>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchCountries();
  }

  void fetchCountries() async {
    var countries = await ApiService.getAllCountries();
    allCountries.assignAll(countries);
    filteredCountries.assignAll(countries); // Initially show all countries
  }

  void filterCountries(String query) {
    if (query.isEmpty) {
      filteredCountries.assignAll(allCountries);
    } else {
      filteredCountries.assignAll(
        allCountries
            .where((country) =>
                country.name.toLowerCase().contains(query.toLowerCase()))
            .toList(),
      );
    }
  }
}

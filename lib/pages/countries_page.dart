import 'package:and_one/controllers/custom_search_controller.dart';
import 'package:and_one/models/country.dart';
import 'package:and_one/pages/bottom_bar_page.dart';
import 'package:and_one/pages/leagues_page.dart';
import 'package:and_one/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';

class CountriesPage extends StatelessWidget {
  CountriesPage({super.key});

  // List<Country> countries = [];

  // Future getCountries() async {
  //   countries = await ApiService.getAllCountries();
  // }

  final CustomSearchController controller = Get.put(CustomSearchController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: Colors.transparent,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.black87,
        actions: [
          GestureDetector(
            onTap: () {
              Get.offAll(() => BottomBarPage());
            },
            child: Container(
              margin: EdgeInsets.only(right: 15),
              child: Text(
                "Skip",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          )
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: EdgeInsets.all(10),
            child: TextField(
              onChanged: controller.filterCountries,
              decoration: InputDecoration(
                labelText: "Search country...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                prefixIcon: Icon(Icons.search),
                floatingLabelBehavior: FloatingLabelBehavior.auto,
              ),
            ),
          ),

          // Country List
          Expanded(
            child: Obx(() {
              if (controller.filteredCountries.isEmpty) {
                return Center(child: Text("No countries found"));
              }
              return ListView.builder(
                itemCount: controller.filteredCountries.length,
                itemBuilder: (context, index) {
                  Country country = controller.filteredCountries[index];
                  return GestureDetector(
                    onTap: () {
                      Get.to(() => LeaguesPage(country: country));
                    },
                    child: ListTile(
                      leading: Image.network(country.img, height: 60),
                      title: Text(country.name),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}

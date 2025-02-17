import 'package:and_one/models/country.dart';
import 'package:and_one/pages/bottom_bar_page.dart';
import 'package:and_one/pages/leagues_page.dart';
import 'package:and_one/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EntryPage extends StatelessWidget {
  EntryPage({super.key});

  List<Country> countries = [];

  Future getCountries() async {
    countries = await ApiService.getAllCountries();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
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
      body: FutureBuilder(
          future: getCountries(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.done) {
              return ListView.builder(
                  itemCount: countries.length,
                  itemBuilder: (context, index) => GestureDetector(
                        onTap: () {
                          Get.to(() => LeaguesPage(
                                country: countries[index],
                              ));
                        },
                        child: ListTile(
                          leading: Image.network(
                            countries[index].img,
                            height: 60,
                          ),
                          title: Text(countries[index].name),
                        ),
                      ));
            } else {
              return Center(
                child: CircularProgressIndicator(),
              );
            }
          }),
    );
  }
}

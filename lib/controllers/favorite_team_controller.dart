import 'package:and_one/models/team.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class FavoriteTeamsController extends GetxController {
  final box = GetStorage();

  var favoriteTeams = <Team>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadFavorites(); // Load stored favorites when the app starts
  }

  void loadFavorites() {
    List<dynamic>? storedData = box.read<List>('favoriteTeams');
    if (storedData != null) {
      favoriteTeams.value =
          storedData.map((team) => Team.fromJson(team)).toList();
    }
  }

  void toggleFavoriteTeam(Team team) {
    if (isTeamFavorited(team)) {
      favoriteTeams.removeWhere((t) => t.id == team.id);
    } else {
      favoriteTeams.add(team);
    }
    box.write('favoriteTeams', favoriteTeams.map((t) => t.toJson()).toList());
  }

  // List<Team> getFavoriteTeams() {
  //   List<dynamic>? storedData = box.read<List>('favoriteTeams');

  //   if (storedData == null) return [];

  //   return storedData
  //       .map((team) => Team.fromJson(team as Map<String, dynamic>))
  //       .toList();
  // }

  bool isTeamFavorited(Team team) {
    return favoriteTeams.any((t) => t.id == team.id);
  }
}

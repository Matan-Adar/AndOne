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
    var storedData = box.read<List<dynamic>>('favoriteTeams');
    if (storedData != null) {
      favoriteTeams.value = storedData
          .map((team) => Team.fromJson(team as Map<String, dynamic>))
          .toList();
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

  bool isTeamFavorited(Team team) {
    return favoriteTeams.any((t) => t.id == team.id);
  }
}

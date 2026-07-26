import 'package:my_fav_places/model/fav_place.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FavPlaceNotifier extends StateNotifier<List<FavPlace>> {
  FavPlaceNotifier() : super([]);

  // adding data
  void addFavPlace(FavPlace favPlace) {
    state = [...state, favPlace];
  }

  // removing data
  void removePlace(FavPlace favPlace) {
    state = state.where((f) => f.id != favPlace.id).toList();
  }

  // getting data
  List<FavPlace> getFavPlace() {
    return List.from(state);
  }
}

//provider
final favPlaceProvider =
    StateNotifierProvider<FavPlaceNotifier, List<FavPlace>>((ref) {
      return FavPlaceNotifier();
    });

  // final favoriteProductProvider =
  // StateNotifierProvider<Notifier class name, List<Model File Class Name>>((ref) {
  //   return Notifier class name ();
  // });

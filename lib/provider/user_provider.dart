import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:favourite_place/models/placees_models.dart';

class UserDataNotifier extends StateNotifier<List<Place>> {
  UserDataNotifier() : super([]);

  void addPlace(String title, File image, PlaceLocation location) {
    final newPlace = Place(title: title, image: image, location: location);
    state = [newPlace, ...state];
  }
}

final userProvider = StateNotifierProvider<UserDataNotifier, List<Place>>(
        (ref) => UserDataNotifier());

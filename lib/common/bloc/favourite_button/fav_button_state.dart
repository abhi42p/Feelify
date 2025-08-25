abstract class FavButtonState {}

class FavButtonIntial extends FavButtonState {}

class FavButtonUpdated extends FavButtonState {
  final bool isFav;

  FavButtonUpdated({required this.isFav});
}

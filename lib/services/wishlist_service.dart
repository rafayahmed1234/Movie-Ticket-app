import 'package:shared_preferences/shared_preferences.dart';

class WishlistService {
  static const String _key = 'movie_ticket_app_wishlist_ids';

  static Future<List<String>> getWishlist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.reload(); // Force reload from disk
    return prefs.getStringList(_key) ?? [];
  }

  static Future<void> toggleFavorite(String movieId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.reload();
    List<String> wishlist = prefs.getStringList(_key) ?? [];
    if (wishlist.contains(movieId)) {
      wishlist.remove(movieId);
    } else {
      wishlist.add(movieId);
    }
    await prefs.setStringList(_key, wishlist);
  }

  static Future<bool> isFavorite(String movieId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.reload();
    final wishlist = prefs.getStringList(_key) ?? [];
    return wishlist.contains(movieId);
  }
}

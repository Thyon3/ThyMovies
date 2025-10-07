import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:responsive_online_shopping_uil/common/dependencyInjection/service_locator.dart';
import 'package:responsive_online_shopping_uil/core/constants/api_constants.dart';
import 'package:responsive_online_shopping_uil/services/socket_services.dart';

part 'likes_controller.g.dart';

@riverpod
class LikesController extends _$LikesController {
  late final SocketService _socketService;

  @override
  Map<String, Map<String, dynamic>> build() {
    _socketService = locator<SocketService>();
    return {}; // Holds { bookId: { likesCount, isLiked } }
  }

  /// Connects socket and listens to real-time like updates
  void connectSocket(String userId) {
    _socketService.connect(userId);

    _socketService.onLikesUpdated((data) {
      final bookId = data['bookId'] as String?;
      if (bookId == null) {
        print('⚠️ Received likesUpdated with null bookId: $data');
        return;
      }

      print('📡 Received likesUpdated: $data');
      state = {
        ...state,
        bookId: {
          'likesCount': data['likesCount'] ?? 0,
          'isLiked': data['isLiked'] ?? false,
        },
      };
    });
  }

  /// Fetch initial like data for a book
  Future<void> fetchLikes(String bookId) async {
    final token = ApiConstants.token;
    if (token == null || token.isEmpty) {
      print('⚠️ No token found — please log in first');
      return;
    }

    try {
      final url = Uri.parse('http://10.0.2.2:3000/api/book/$bookId/likes');
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        print('📥 Fetched likes: $data');
        state = {
          ...state,
          bookId: {
            'likesCount': data['likesCount'] ?? 0,
            'isLiked': data['isLiked'] ?? false,
          },
        };
      } else {
        print('❌ Failed to fetch likes: ${response.body}');
      }
    } catch (e, st) {
      print('💥 Error fetching likes: $e');
      print(st);
    }
  }

  /// Toggle like on a book
  Future<void> toggleLike(String bookId) async {
    final token = ApiConstants.token;

    if (token == null || token.isEmpty) {
      print('⚠️ No token found — please log in first');
      return;
    }

    try {
      final url = Uri.parse('http://10.0.2.2:3000/api/book/$bookId/like');
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        print('✅ Like toggled successfully: ${response.body}');
        final data = jsonDecode(response.body);
        state = {
          ...state,
          bookId: {
            'likesCount':
                data['likesCount'] ?? (state[bookId]?['likesCount'] ?? 0),
            'isLiked': data['isLiked'] ?? (state[bookId]?['isLiked'] ?? false),
          },
        };
        _socketService.emitLike(bookId);
      } else if (response.statusCode == 401) {
        print('🔒 Unauthorized: Please log in again');
      } else {
        print('❌ Failed to toggle like: ${response.body}');
      }
    } catch (e, st) {
      print('💥 Error toggling like: $e');
      print(st);
    }
  }

  /// Disconnect socket cleanly
  void disconnect() {
    _socketService.disconnect();
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:readmore/readmore.dart';
import 'package:responsive_online_shopping_uil/features/comments/controllers/get_replies.dart';
import 'package:responsive_online_shopping_uil/features/comments/controllers/local_comment_like_controller.dart';
import 'package:responsive_online_shopping_uil/model/comments.dart';
import 'package:responsive_online_shopping_uil/resources/constants/text_style.dart';

class RepliesList extends ConsumerStatefulWidget {
  final Comments parentComment;
  const RepliesList({super.key, required this.parentComment});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _RepliesListState();
}

class _RepliesListState extends ConsumerState<RepliesList> {
  final ScrollController _scrollController = ScrollController();
  int _page = 1;
  final int _limit = 10;
  bool _hasFetched = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_hasFetched) {
        _hasFetched = true;
        print(
          'Fetching replies for parentComment.id: ${widget.parentComment.id}',
        );
        ref
            .read(getRepliesProvider.notifier)
            .getCommentReplies(
              parentId: widget.parentComment.id,
              page: _page,
              limit: _limit,
              isRefersh: true,
            );
      }
    });

    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        _page++;
        ref
            .read(getRepliesProvider.notifier)
            .getCommentReplies(
              parentId: widget.parentComment.id,
              page: _page,
              limit: _limit,
              isRefersh: false,
            );
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final repliesAsync = ref.watch(getRepliesProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.sizeOf(context).width;

    return repliesAsync.when(
      data: (replies) {
        if (replies.isEmpty) {
          return const SizedBox(); // No replies yet
        }

        print('Rendering replies: ${replies.map((r) => r.id).toList()}');
        return Padding(
          padding: EdgeInsets.only(
            left: MediaQuery.sizeOf(context).width * 0.01,
            top: 8,
            bottom: 4,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(replies.length, (index) {
              final r = replies[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundImage: AssetImage(
                        r.user.profileImage ?? 'assets/user.jpg',
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            r.user.name,
                            style: appTextStyle.copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: screenWidth * 0.038,
                            ),
                          ),
                          ReadMoreText(
                            r.content,
                            trimLines: 2,
                            trimMode: TrimMode.Line,
                            trimCollapsedText: '   Show more',
                            trimExpandedText: '   Show less',
                            colorClickableText: Theme.of(context).primaryColor,
                            style: GoogleFonts.lato(
                              textStyle: const TextStyle(fontSize: 16),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Text(
                                "${ref.watch(localCommentLikeController(r)).likes.length} likes",
                                style: TextStyle(
                                  fontSize: 13,
                                  color:
                                      isDark
                                          ? Colors.white70
                                          : Colors.grey[700],
                                ),
                              ),
                              const Spacer(),
                              IconButton(
                                onPressed: () {
                                  ref
                                      .read(
                                        localCommentLikeController(r).notifier,
                                      )
                                      .toggleLike();
                                },
                                icon:
                                    ref
                                            .watch(
                                              localCommentLikeController(r),
                                            )
                                            .isLikedByCurrentUser
                                        ? const Icon(Iconsax.heart5)
                                        : const Icon(Iconsax.heart),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        );
      },
      loading:
          () => const Padding(
            padding: EdgeInsets.only(left: 60, top: 8),
            child: SpinKitThreeBounce(size: 20, color: Colors.grey),
          ),
      error:
          (err, _) => const Padding(
            padding: EdgeInsets.only(left: 60, top: 8),
            child: Text(
              "Error loading replies",
              style: TextStyle(color: Colors.red, fontSize: 13),
            ),
          ),
    );
  }
}

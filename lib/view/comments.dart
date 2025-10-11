import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';
import 'package:readmore/readmore.dart';
import 'package:responsive_online_shopping_uil/features/comments/controllers/add_comment.dart';
import 'package:responsive_online_shopping_uil/features/comments/controllers/get_comments.dart';
import 'package:responsive_online_shopping_uil/features/comments/controllers/local_comment_like_controller.dart';
import 'package:responsive_online_shopping_uil/features/comments/widgets/replies_bottom_sheet.dart';
import 'package:responsive_online_shopping_uil/model/comments.dart';
import 'package:responsive_online_shopping_uil/model/user.dart';
import 'package:responsive_online_shopping_uil/resources/constants/text_style.dart';

class CommentsBottomSheet extends ConsumerStatefulWidget {
  final String bookId;
  const CommentsBottomSheet({super.key, required this.bookId});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _CommentsBottomSheetState();
}

class _CommentsBottomSheetState extends ConsumerState<CommentsBottomSheet> {
  final _commentContentController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final FocusNode _focusNode = FocusNode();
  int _page = 1;
  final int _limit = 10;

  @override
  void initState() {
    super.initState();

    // Fetch initial comments
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(getCommentsProvider.notifier)
          .getBookComments(
            bookId: widget.bookId,
            page: _page,
            limit: _limit,
            isRefersh: true,
          );
    });
  }

  @override
  void dispose() {
    _commentContentController.dispose();
    _scrollController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final commentsAsync = ref.watch(getCommentsProvider);

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.7,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (_, controller) {
        return Container(
          decoration: BoxDecoration(
            color: isDark ? Colors.grey[900] : Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              SizedBox(height: screenHeight * 0.02),
              Container(
                width: 40,
                height: 5,
                decoration: BoxDecoration(
                  color: isDark ? Colors.white54 : Colors.black54,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              SizedBox(height: screenHeight * 0.01),

              // Comments list
              Flexible(
                child: RefreshIndicator(
                  onRefresh: () async {
                    _page = 1;
                    await ref
                        .read(getCommentsProvider.notifier)
                        .getBookComments(
                          bookId: widget.bookId,
                          page: _page,
                          limit: _limit,
                          isRefersh: true,
                        );
                  },
                  child: commentsAsync.when(
                    data: (comments) {
                      if (comments.isEmpty) {
                        return const Center(child: Text("No comments yet."));
                      }

                      return ListView.builder(
                        shrinkWrap: true,
                        controller: _scrollController,
                        itemCount: comments.length,
                        itemBuilder: (context, index) {
                          final c = comments[index];

                          return StatefulBuilder(
                            builder: (context, setLocalState) {
                              bool showReplies = c.showReplies ?? false;

                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CircleAvatar(
                                          radius: 25,
                                          backgroundImage: AssetImage(
                                            c.user.profileImage ??
                                                'assets/user.jpg',
                                          ),
                                        ),
                                        const SizedBox(width: 16),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    c.user.name,
                                                    style: appTextStyle
                                                        .copyWith(
                                                          fontSize:
                                                              screenWidth *
                                                              0.04,
                                                        ),
                                                  ),
                                                ],
                                              ),
                                              ReadMoreText(
                                                c.content,
                                                trimLines: 2,
                                                colorClickableText:
                                                    Theme.of(
                                                      context,
                                                    ).primaryColor,
                                                trimMode: TrimMode.Line,
                                                trimCollapsedText:
                                                    '   Show more',
                                                trimExpandedText: '  Show less',
                                                style: GoogleFonts.lato(
                                                  textStyle: const TextStyle(
                                                    fontSize: 18,
                                                  ),
                                                ),
                                                moreStyle: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                  color:
                                                      Theme.of(
                                                        context,
                                                      ).primaryColor,
                                                ),
                                                lessStyle: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                  color:
                                                      Theme.of(
                                                        context,
                                                      ).primaryColor,
                                                ),
                                              ),

                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  if (ref
                                                      .watch(
                                                        localCommentLikeController(
                                                          c,
                                                        ),
                                                      )
                                                      .likes
                                                      .isNotEmpty)
                                                    Text(
                                                      '${ref.watch(localCommentLikeController(c)).likes.length} likes',
                                                      style: const TextStyle(
                                                        fontSize: 18,
                                                      ),
                                                    ),
                                                  TextButton(
                                                    onPressed: () {
                                                      ref
                                                          .watch(
                                                            replyingToProvider
                                                                .notifier,
                                                          )
                                                          .state = c;
                                                      _commentContentController
                                                              .text =
                                                          '@${c.user.name} ';
                                                      _commentContentController
                                                              .selection =
                                                          TextSelection.fromPosition(
                                                            TextPosition(
                                                              offset:
                                                                  _commentContentController
                                                                      .text
                                                                      .length,
                                                            ),
                                                          );
                                                      FocusScope.of(
                                                        context,
                                                      ).requestFocus(
                                                        _focusNode,
                                                      );
                                                    },
                                                    child: const Text('Reply'),
                                                  ),
                                                  IconButton(
                                                    onPressed: () {
                                                      ref
                                                          .read(
                                                            localCommentLikeController(
                                                              c,
                                                            ).notifier,
                                                          )
                                                          .toggleLike();
                                                    },
                                                    icon:
                                                        ref
                                                                .watch(
                                                                  localCommentLikeController(
                                                                    c,
                                                                  ),
                                                                )
                                                                .isLikedByCurrentUser
                                                            ? const Icon(
                                                              Iconsax.heart5,
                                                              color:
                                                                  Color.fromARGB(
                                                                    255,
                                                                    182,
                                                                    85,
                                                                    78,
                                                                  ),
                                                            )
                                                            : const Icon(
                                                              Iconsax.heart,
                                                            ),
                                                  ),
                                                ],
                                              ),

                                              // View replies toggle
                                              if ((c.replies?.isNotEmpty ??
                                                  false))
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                        left: 4,
                                                      ),
                                                  child: TextButton(
                                                    onPressed: () {
                                                      setLocalState(() {
                                                        c.showReplies =
                                                            !showReplies;
                                                      });
                                                    },
                                                    child: Text(
                                                      showReplies
                                                          ? "-- Hide replies"
                                                          : "-- View ${c.replies!.length} replies",
                                                      style: const TextStyle(
                                                        color: Colors.grey,
                                                      ),
                                                    ),
                                                  ),
                                                ),

                                              // Show replies inline
                                              if (showReplies)
                                                RepliesList(parentComment: c),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      );
                    },
                    loading:
                        () => const Center(
                          child: SpinKitThreeBounce(
                            size: 30,
                            color: Colors.grey,
                          ),
                        ),
                    error:
                        (err, _) => Padding(
                          padding: const EdgeInsets.all(16),
                          child: Center(
                            child: Text(
                              "Error: $err",
                              style: const TextStyle(color: Colors.red),
                            ),
                          ),
                        ),
                  ),
                ),
              ),

              // Input section
              Padding(
                padding: EdgeInsets.only(
                  left: screenWidth * 0.04,
                  right: screenWidth * 0.02,
                  bottom: screenHeight * 0.03,
                ),
                child: Row(
                  children: [
                    const CircleAvatar(
                      backgroundImage: AssetImage("assets/user.jpg"),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _commentContentController,
                        focusNode: _focusNode,
                        decoration: InputDecoration(
                          hintText: "Add a comment...",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      icon:
                          ref.watch(addCommentProvider).isLoading
                              ? SpinKitThreeBounce(
                                size: 20,
                                color: isDark ? Colors.white : Colors.black,
                              )
                              : const Icon(Icons.send),
                      onPressed:
                          ref.watch(addCommentProvider).isLoading
                              ? null
                              : () {
                                final content =
                                    _commentContentController.text.trim();
                                final replyingTo = ref.watch(
                                  replyingToProvider,
                                );

                                if (content.isEmpty) return;

                                ref
                                    .read(addCommentProvider.notifier)
                                    .writeComment(
                                      context: context,
                                      content: content,
                                      bookId: widget.bookId,
                                      parentId: replyingTo?.id,
                                    )
                                    .then((_) {
                                      _commentContentController.clear();
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          backgroundColor: Colors.green,
                                          content: Row(
                                            children: [
                                              Icon(
                                                Icons.check_circle,
                                                color: Colors.white,
                                              ),
                                              SizedBox(width: 8),
                                              Text(
                                                "Comment posted successfully!",
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    });

                                if (replyingTo == null) {
                                  ref
                                      .read(getCommentsProvider.notifier)
                                      .addComment(
                                        newComment: Comments(
                                          id: 'userId',
                                          likes: [],
                                          content: content,
                                          user: user,
                                          book: 'book',
                                        ),
                                      );
                                }

                                _commentContentController.clear();
                                ref.watch(replyingToProvider.notifier).state =
                                    null;
                              },
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

final replyingToProvider = StateProvider.autoDispose<Comments?>((ref) => null);

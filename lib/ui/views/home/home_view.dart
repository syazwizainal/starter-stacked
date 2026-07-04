import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:uniconfess/ui/common/app_colors.dart';
import 'package:uniconfess/ui/common/ui_helpers.dart';

import 'home_viewmodel.dart';

class HomeView extends StackedView<HomeViewModel> {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget builder(BuildContext context, HomeViewModel viewModel, Widget? child) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'UniConfess 🤫',
                    style: TextStyle(
                      fontSize: getResponsiveLargeFontSize(context),
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  verticalSpaceTiny,
                  Text(
                    'Spill the tea, anonymously.',
                    style: TextStyle(
                      fontSize: getResponsiveSmallFontSize(context),
                      color: kcLightGrey,
                    ),
                  ),
                ],
              ),
              CircleAvatar(
                radius: 20,
                backgroundColor: kcPrimaryColor.withOpacity(0.2),
                child: const Icon(
                  Icons.vpn_key_rounded,
                  color: kcPrimaryColor,
                ),
              ),
            ],
          ),
          verticalSpaceMedium,

          // Quick Actions / Counter Widget
          Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  kcPrimaryColor,
                  kcPrimaryColorDark.withOpacity(0.8),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: kcPrimaryColor.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Total Confession Taps',
                        style: TextStyle(
                          color: Colors.white70,
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                      verticalSpaceTiny,
                      Text(
                        viewModel.counterLabel,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: viewModel.incrementCounter,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: kcPrimaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Tap Me'),
                ),
              ],
            ),
          ),
          verticalSpaceMedium,

          Text(
            'Latest Confessions',
            style: TextStyle(
              fontSize: getResponsiveMediumFontSize(context),
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          verticalSpaceSmall,

          // Confessions list
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: _dummyConfessions.length,
              itemBuilder: (context, index) {
                final confession = _dummyConfessions[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.1),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: confession.tagColor.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  confession.tag,
                                  style: TextStyle(
                                    color: confession.tagColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              horizontalSpaceSmall,
                              Text(
                                confession.timeAgo,
                                style: const TextStyle(
                                  color: kcLightGrey,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          const Icon(
                            Icons.more_horiz,
                            color: kcLightGrey,
                          ),
                        ],
                      ),
                      verticalSpaceSmall,
                      Text(
                        confession.text,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          height: 1.4,
                        ),
                      ),
                      verticalSpaceMedium,
                      Row(
                        children: [
                          Icon(
                            Icons.favorite_border_rounded,
                            size: 18,
                            color: Colors.white.withOpacity(0.6),
                          ),
                          horizontalSpaceTiny,
                          Text(
                            '${confession.likes}',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.6),
                              fontSize: 12,
                            ),
                          ),
                          horizontalSpaceMedium,
                          Icon(
                            Icons.chat_bubble_outline_rounded,
                            size: 18,
                            color: Colors.white.withOpacity(0.6),
                          ),
                          horizontalSpaceTiny,
                          Text(
                            '${confession.comments}',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.6),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  HomeViewModel viewModelBuilder(BuildContext context) => HomeViewModel();

  @override
  void onViewModelReady(HomeViewModel viewModel) {
    super.onViewModelReady(viewModel);
    initialiseSpecialViewModelsOnce;
  }
}

class ConfessionItem {
  final String tag;
  final Color tagColor;
  final String timeAgo;
  final String text;
  final int likes;
  final int comments;

  ConfessionItem({
    required this.tag,
    required this.tagColor,
    required this.timeAgo,
    required this.text,
    required this.likes,
    required this.comments,
  });
}

final List<ConfessionItem> _dummyConfessions = [
  ConfessionItem(
    tag: '#Love',
    tagColor: Colors.pinkAccent,
    timeAgo: '12m ago',
    text:
        'To the girl who sat next to me during the CS exam and lent me her pen when mine died: you literally saved my life, and I think I might be in love with you.',
    likes: 42,
    comments: 7,
  ),
  ConfessionItem(
    tag: '#ExamFails',
    tagColor: Colors.amber,
    timeAgo: '1h ago',
    text:
        'Calculus III final took whatever soul I had left. I wrote "Euler was a cool guy" for question 5 because I forgot the formula entirely. Pray for me.',
    likes: 112,
    comments: 24,
  ),
  ConfessionItem(
    tag: '#DormSecrets',
    tagColor: Colors.cyanAccent,
    timeAgo: '3h ago',
    text:
        'Whoever keeps stealing my oat milk from the communal fridge: I have started labeling it "biological samples" and somehow it is still disappearing.',
    likes: 89,
    comments: 18,
  ),
];

import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:uniconfess/ui/common/app_colors.dart';
import 'package:uniconfess/ui/common/ui_helpers.dart';

import 'communities_viewmodel.dart';

class CommunitiesView extends StackedView<CommunitiesViewModel> {
  const CommunitiesView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    CommunitiesViewModel viewModel,
    Widget? child,
  ) {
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
                    'Communities 👥',
                    style: TextStyle(
                      fontSize: getResponsiveLargeFontSize(context),
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  verticalSpaceTiny,
                  Text(
                    'Find your tribe, filter the noise.',
                    style: TextStyle(
                      fontSize: getResponsiveSmallFontSize(context),
                      color: kcLightGrey,
                    ),
                  ),
                ],
              ),
              CircleAvatar(
                radius: 20,
                backgroundColor: Colors.blueAccent.withOpacity(0.2),
                child: const Icon(
                  Icons.group_add_rounded,
                  color: Colors.blueAccent,
                ),
              ),
            ],
          ),
          verticalSpaceMedium,

          // Search Box
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.white.withOpacity(0.1),
                width: 1,
              ),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.search_rounded,
                  color: kcLightGrey,
                ),
                horizontalSpaceSmall,
                Expanded(
                  child: TextField(
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Search departments, dorms or clubs...',
                      hintStyle: TextStyle(color: kcLightGrey),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
          verticalSpaceMedium,

          Text(
            'Trending Categories',
            style: TextStyle(
              fontSize: getResponsiveMediumFontSize(context),
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          verticalSpaceSmall,

          // Horizontal Category list
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final category = _categories[index];
                return Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.1),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    category,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              },
            ),
          ),
          verticalSpaceMedium,

          Text(
            'Explore Boards',
            style: TextStyle(
              fontSize: getResponsiveMediumFontSize(context),
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          verticalSpaceSmall,

          // Communities list
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: _dummyCommunities.length,
              itemBuilder: (context, index) {
                final community = _dummyCommunities[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        community.color.withOpacity(0.15),
                        community.color.withOpacity(0.02),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: community.color.withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: community.color.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          community.icon,
                          color: community.color,
                          size: 28,
                        ),
                      ),
                      horizontalSpaceMedium,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              community.name,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            verticalSpaceTiny,
                            Text(
                              community.description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.7),
                                fontSize: 12,
                              ),
                            ),
                            verticalSpaceSmall,
                            Text(
                              '${community.members} active confessors',
                              style: TextStyle(
                                color: community.color.withOpacity(0.8),
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: Colors.white60,
                          size: 16,
                        ),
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
  CommunitiesViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      CommunitiesViewModel();  @override
  void onViewModelReady(CommunitiesViewModel viewModel) {
    super.onViewModelReady(viewModel);
    initialiseSpecialViewModelsOnce;
  }
}

class CommunityItem {
  final String name;
  final String description;
  final IconData icon;
  final Color color;
  final String members;

  CommunityItem({
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
    required this.members,
  });
}

final List<String> _categories = [
  '🔥 Popular',
  '📚 Academics',
  '🏠 Dorm Life',
  '💬 General Secrets',
  '❤️ Relationships',
];

final List<CommunityItem> _dummyCommunities = [
  CommunityItem(
    name: 'Computer Science Dept',
    description:
        'Bugs, binary search, and tears. Confess your coding nightmares here.',
    icon: Icons.code_rounded,
    color: Colors.purpleAccent,
    members: '1.4k',
  ),
  CommunityItem(
    name: 'Oak Hall Dorms',
    description:
        'Roommate venting, corridor ghosts, and mid-night fire alarms.',
    icon: Icons.nightlife_rounded,
    color: Colors.orangeAccent,
    members: '820',
  ),
  CommunityItem(
    name: 'Uni Crushes',
    description:
        'Saw someone cute at the library? Post your love letters anonymously.',
    icon: Icons.favorite_rounded,
    color: Colors.pinkAccent,
    members: '2.1k',
  ),
  CommunityItem(
    name: 'Engineering Struggles',
    description:
        'Thermodynamics makes no sense. Vent about labs and math projects.',
    icon: Icons.architecture_rounded,
    color: Colors.tealAccent,
    members: '670',
  ),
];

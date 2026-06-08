import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:umrahhub/features/main/viewmodel/accommodations/accommodations_screen_viewmodel.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';

class AccommodationTabs extends ConsumerStatefulWidget {
  final List<String> tabs;
  const AccommodationTabs({super.key, required this.tabs});

  @override
  ConsumerState<AccommodationTabs> createState() => _AccommodationTabsState();
}

class _AccommodationTabsState extends ConsumerState<AccommodationTabs>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: widget.tabs.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withAlpha(10),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TabBar(
        controller: _tabController,
        onTap: (index) =>
            ref.read(accommodationTabProvider.notifier).state = index,
        isScrollable: false,
        tabAlignment: TabAlignment.fill,
        labelColor: AppColors.darkBlue,
        unselectedLabelColor: AppColors.grey,
        labelStyle: AppTextStyles.body.copyWith(fontWeight: FontWeight.w500),
        unselectedLabelStyle: AppTextStyles.body,
        indicatorColor: AppColors.darkBlue,
        indicatorWeight: 2.5,
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: AppColors.grey.withAlpha(40),
        tabs: widget.tabs.map((t) => Tab(text: t)).toList(),
      ),
    );
  }
}

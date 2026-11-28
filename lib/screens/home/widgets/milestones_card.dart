import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../home_styles.dart';
import '../home_dashboard_data.dart';

class MilestonesCard extends StatelessWidget {
  final HomeDashboardData data;

  const MilestonesCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    double w(double value) => AppDimensions.width(context, value);
    double h(double value) => AppDimensions.height(context, value);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(w(16)),
      decoration: HomeStyles.whiteCardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Milestones Timeline',
                style: HomeStyles.sectionTitle(context),
              ),
              Text(
                'Step ${data.currentStep} of ${data.totalSteps}',
                style: HomeStyles.sectionSubtitle(context),
              ),
            ],
          ),
          SizedBox(height: h(16)),
          ...List.generate(data.milestones.length, (index) {
            return _MilestoneRow(
              item: data.milestones[index],
              isLast: index == data.milestones.length - 1,
            );
          }),
        ],
      ),
    );
  }
}

class _MilestoneRow extends StatelessWidget {
  final LoanMilestoneItem item;
  final bool isLast;

  const _MilestoneRow({required this.item, required this.isLast});

  @override
  Widget build(BuildContext context) {
    double w(double value) => AppDimensions.width(context, value);
    double h(double value) => AppDimensions.height(context, value);

    final isCompleted = item.state == MilestoneState.completed;
    final isActive = item.state == MilestoneState.active;
    final isPending = item.state == MilestoneState.pending;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: w(26),
                height: w(26),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isCompleted
                      ? AppColors.blueChinta
                      : isActive
                      ? AppColors.illustrationBackground
                      : AppColors.lightblue,
                  border: Border.all(
                    color: isActive || isCompleted
                        ? AppColors.blueChinta
                        : AppColors.borderColor,
                    width: isActive ? 2 : 1,
                  ),
                ),
                alignment: Alignment.center,
                child: isCompleted
                    ? Icon(Icons.check, size: w(14), color: AppColors.white)
                    : isActive
                    ? Container(
                        width: w(9),
                        height: w(9),
                        decoration: const BoxDecoration(
                          color: AppColors.blueChinta,
                          shape: BoxShape.circle,
                        ),
                      )
                    : Icon(
                        isLast
                            ? Icons.account_balance_wallet_outlined
                            : Icons.verified_user_outlined,
                        size: w(13),
                        color: AppColors.secondaryText,
                      ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 1.5,
                    margin: EdgeInsets.symmetric(vertical: h(3)),
                    color: isCompleted
                        ? AppColors.blueChinta
                        : AppColors.borderColor,
                  ),
                ),
            ],
          ),
          SizedBox(width: w(12)),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : h(14)),
              child: isActive
                  ? Container(
                      padding: EdgeInsets.all(w(12)),
                      decoration: HomeStyles.activeMilestoneBoxDecoration(
                        context,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  item.title,
                                  style: HomeStyles.milestoneTitle(
                                    context,
                                    isActive: true,
                                    isPending: false,
                                  ),
                                ),
                              ),
                              SizedBox(width: w(5)),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: w(8),
                                  vertical: h(3),
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.badgeBackground,
                                  borderRadius: BorderRadius.circular(w(6)),
                                ),
                                child: Text(
                                  item.timestamp.toUpperCase(),
                                  style: HomeStyles.activeBadgeText(context),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: h(5)),
                          Text(
                            item.description,
                            style: HomeStyles.milestoneSubtitle(
                              context,
                              isActive: true,
                            ),
                          ),
                          if (item.estimatedCompletion != null) ...[
                            SizedBox(height: h(6)),
                            Row(
                              children: [
                                Icon(
                                  Icons.hourglass_bottom_rounded,
                                  size: w(13),
                                  color: AppColors.blueChinta,
                                ),
                                SizedBox(width: w(5)),
                                Text(
                                  item.estimatedCompletion!,
                                  style: HomeStyles.estTimeText(context),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                item.title,
                                style: HomeStyles.milestoneTitle(
                                  context,
                                  isActive: false,
                                  isPending: isPending,
                                ),
                              ),
                            ),
                            SizedBox(width: w(5)),
                            Text(
                              item.timestamp,
                              style: HomeStyles.milestoneTime(context),
                            ),
                          ],
                        ),
                        SizedBox(height: h(3)),
                        Text(
                          item.description,
                          style: HomeStyles.milestoneSubtitle(
                            context,
                            isActive: false,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

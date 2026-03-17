import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../cctv/domain/entities/cctv_entity.dart';

/// Grid untuk menampilkan CCTV devices.
class CCTVGrid extends StatelessWidget {
  final List<CCTVEntity> cctvs;

  const CCTVGrid({
    super.key,
    required this.cctvs,
  });

  Color _getStatusColor(CCTVStatus status) {
    return switch (status) {
      CCTVStatus.online => AppColors.cctvOnline,
      CCTVStatus.offline => AppColors.cctvOffline,
      CCTVStatus.alert => AppColors.cctvAlert,
    };
  }

  IconData _getStatusIcon(CCTVStatus status) {
    return switch (status) {
      CCTVStatus.online => Icons.check_circle,
      CCTVStatus.offline => Icons.cancel,
      CCTVStatus.alert => Icons.warning,
    };
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: AppDimensions.cctvGridAspectRatio,
        crossAxisSpacing: AppDimensions.cctvGridSpacing,
        mainAxisSpacing: AppDimensions.cctvGridSpacing,
      ),
      itemCount: cctvs.length,
      itemBuilder: (context, index) {
        final cctv = cctvs[index];
        final statusColor = _getStatusColor(cctv.status);

        return GestureDetector(
          onTap: () => context.go('/cctv/${cctv.id}'),
          child: Card(
            child: Stack(
              children: [
                // Background video streaming placeholder
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.surfaceDark,
                    borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.videocam,
                      size: 48,
                      color: statusColor.withValues(alpha: 0.5),
                    ),
                  ),
                ),

                // Content
                Positioned.fill(
                  child: Padding(
                    padding: const EdgeInsets.all(AppDimensions.spacingM),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header with name
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    cctv.name,
                                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.textOnPrimary,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    cctv.location,
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: AppColors.textHint,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        // Status badge
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              _getStatusIcon(cctv.status),
                              size: AppDimensions.iconS,
                              color: statusColor,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              cctv.status.toString().split('.').last.toUpperCase(),
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: statusColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

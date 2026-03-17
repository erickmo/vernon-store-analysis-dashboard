import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/di/injection.dart';
import '../../../cctv/domain/entities/cctv_entity.dart';
import '../../../cctv/presentation/cubit/cctv_list_cubit.dart';
import '../../../cctv/presentation/cubit/cctv_list_state.dart';
import '../widgets/cctv_grid.dart';
import '../widgets/stats_card.dart';

/// Home page dashboard menampilkan CCTV grid dan stats.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<CCTVListCubit>()..loadCCTVList(),
      child: const _HomePageView(),
    );
  }
}

class _HomePageView extends StatelessWidget {
  const _HomePageView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.dashboard),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'logout') {
                context.go('/login');
              }
            },
            itemBuilder: (BuildContext context) => [
              const PopupMenuItem(
                value: 'logout',
                child: Text(AppStrings.logout),
              ),
            ],
          ),
        ],
      ),
      body: BlocBuilder<CCTVListCubit, CCTVListState>(
        builder: (context, state) {
          if (state is CCTVListLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is CCTVListError) {
            return Center(
              child: Text('Error: ${state.message}'),
            );
          }

          if (state is CCTVListLoaded) {
            final cctvs = state.cctvs;
            final onlineCount = cctvs.where((e) => e.status == CCTVStatus.online).length;
            final offlineCount = cctvs.where((e) => e.status == CCTVStatus.offline).length;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(AppDimensions.spacingM),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Stats row
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        StatsCard(
                          title: AppStrings.totalDevices,
                          value: '${cctvs.length}',
                          icon: Icons.videocam,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: AppDimensions.spacingM),
                        StatsCard(
                          title: AppStrings.onlineDevices,
                          value: '$onlineCount',
                          icon: Icons.check_circle,
                          color: AppColors.success,
                        ),
                        const SizedBox(width: AppDimensions.spacingM),
                        StatsCard(
                          title: AppStrings.offlineDevices,
                          value: '$offlineCount',
                          icon: Icons.cancel,
                          color: AppColors.error,
                        ),
                        const SizedBox(width: AppDimensions.spacingM),
                        StatsCard(
                          title: AppStrings.alerts,
                          value: '0',
                          icon: Icons.warning,
                          color: AppColors.warning,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppDimensions.spacingL),

                  // CCTV Grid title
                  Text(
                    AppStrings.cctvManagement,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: AppDimensions.spacingM),

                  // CCTV Grid
                  CCTVGrid(cctvs: cctvs),

                  const SizedBox(height: AppDimensions.spacingL),

                  // Recent Alerts title
                  Text(
                    AppStrings.recentAlerts,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: AppDimensions.spacingM),

                  // Empty alerts state
                  Center(
                    child: Text(AppStrings.noAlerts),
                  ),
                ],
              ),
            );
          }

          return const Center(
            child: Text('No data'),
          );
        },
      ),
    );
  }
}

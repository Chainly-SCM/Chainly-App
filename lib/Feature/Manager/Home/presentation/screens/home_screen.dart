import 'package:chainly/Config/routes/routes.dart';
import 'package:chainly/core/helpers/exports.dart' hide CacheConstants;
import 'package:chainly/config/cache/cache_const.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/core/helpers/ui_helpers.dart';
import 'package:chainly/Feature/Manager/Home/logic/forecasting_cubit/forecasting_cubit.dart';
import 'package:chainly/Feature/Manager/Home/logic/forecasting_cubit/forecasting_state.dart';
import 'package:chainly/Feature/Manager/Home/logic/insights_cubit.dart/insights_cubit.dart';
import 'package:chainly/Feature/Manager/Home/presentation/screens/customdrawer.dart';
import 'package:chainly/Feature/Manager/Home/presentation/widgets/home_header.dart';
import 'package:chainly/Feature/Manager/Home/presentation/widgets/insights_section.dart';
import 'package:chainly/Feature/Manager/Home/presentation/widgets/demand_item.dart';
import 'package:flutter/cupertino.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? userName;
  // Prevent automatic repeated loads when the screen becomes current multiple times
  // (for example when switching tabs). We still allow manual refresh via Pull-to-Refresh.
  bool _hasAutoLoaded = false;

  @override
  void initState() {
    super.initState();
    fetchUserName();
    _loadHomeData();
    _hasAutoLoaded = true;
  }

  void _loadHomeData() {
    // Only fetch insights if we don't already have a successful load.
    // This prevents reloading when returning to the Home screen from
    // another route.
    final insightsCubit = context.read<InsightsCubit>();
    if (insightsCubit.state is! InsightsSuccess &&
        insightsCubit.state is! InsightsLoading) {
      insightsCubit.getAllInsights();
    }

    // Only fetch top products if we don't already have any loaded.
    final forecastingCubit = context.read<ForecastingCubit>();
    if (forecastingCubit.products.isEmpty) {
      forecastingCubit.getTopProducts(3);
    }
  }

  Future<void> fetchUserName() async {
    final name = CacheHelper.getString(key: CacheConstants.userName);
    setState(() {
      userName = name;
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final route = ModalRoute.of(context);
    if (!_hasAutoLoaded && route != null && route.isCurrent) {
      _loadHomeData();
      _hasAutoLoaded = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      displacement: 50,
      backgroundColor: AppColors.primary,

      color: AppColors.white,
      onRefresh: () async {
        _loadHomeData();
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        endDrawer: const CustomEndDrawer(),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                verticalSpace(10),

                /// Header - Fade in from top
                const HomeHeader()
                    .animate()
                    .fadeIn(duration: AppAnimations.normal)
                    .slideY(
                      begin: -0.2,
                      end: 0,
                      duration: AppAnimations.normal,
                      curve: AppAnimations.defaultCurve,
                    ),

                verticalSpace(15),

                /// Welcome Text - Staggered fade in
                Text(
                      userName != null ? "Welcome $userName," : "Welcome,",
                      style: AppTextStyles.fontRegular(fontSize: 22),
                    )
                    .animate(delay: 100.ms)
                    .fadeIn(duration: AppAnimations.normal)
                    .slideX(
                      begin: -0.1,
                      end: 0,
                      duration: AppAnimations.normal,
                      curve: AppAnimations.defaultCurve,
                    ),
                Text(
                      "Ready to manage smarter?",
                      style: AppTextStyles.fontRegular(fontSize: 22),
                    )
                    .animate(delay: 150.ms)
                    .fadeIn(duration: AppAnimations.normal)
                    .slideX(
                      begin: -0.1,
                      end: 0,
                      duration: AppAnimations.normal,
                      curve: AppAnimations.defaultCurve,
                    ),
                verticalSpace(20),

                /// Insights Title
                Text(
                  "Today's Insights",
                  style: AppTextStyles.body1Medium(),
                ).animate(delay: 200.ms).fadeIn(duration: AppAnimations.normal),
                const SizedBox(height: 12),
                BlocBuilder<InsightsCubit, InsightsState>(
                  builder: (context, state) {
                    if (state is InsightsLoading) {
                      return centeredCupertinoLoader()
                          .animate(onPlay: (c) => c.repeat())
                          .shimmer(duration: 1500.ms);
                    } else if (state is InsightsSuccess) {
                      return InsightsSection(insights: state.insights);
                    } else if (state is InsightsFailure) {
                      return Center(child: Text(state.errorMessage))
                          .animate()
                          .fadeIn()
                          .shake(hz: 3, offset: const Offset(5, 0));
                    }

                    // Fallback
                    return InsightsSection(insights: null);
                  },
                ),
                verticalSpace(20),
                Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Rising Demands",
                          style: AppTextStyles.body1Medium(),
                        ),
                        Builder(
                          builder: (context) {
                            final cubit = context.read<ForecastingCubit>();
                            return AnimatedTap(
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  Routes.allrisingDemand,
                                ).then((_) {
                                  cubit.getTopProducts(3);
                                });
                              },
                              child: Text(
                                "See All",
                                style: AppTextStyles.body3Medium(
                                  color: AppColors.black700,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    )
                    .animate(delay: 300.ms)
                    .fadeIn(duration: AppAnimations.normal)
                    .slideY(begin: 0.1, end: 0),
                verticalSpace(5),

                /// Rising Demands
                BlocBuilder<ForecastingCubit, ForecastingState>(
                  builder: (context, state) {
                    final cubit = context.read<ForecastingCubit>();
                    final products = cubit.products;

                    if (state is LoadingProducts && products.isEmpty) {
                      return centeredCupertinoLoader()
                          .animate(onPlay: (c) => c.repeat())
                          .shimmer(duration: 1500.ms);
                    }

                    if (products.isNotEmpty) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          verticalSpace(5),
                          ...products
                              .take(3)
                              .toList()
                              .asMap()
                              .entries
                              .map(
                                (entry) => DemandItem(
                                  title: entry.value.name,
                                  stock: "In-Stock: ${entry.value.stock}",
                                  productId: entry.value.id.toString(),
                                  index: entry.key,
                                  onTap: () => cubit.predictOneProduct(
                                    entry.value.id.toString(),
                                  ),
                                ),
                              ),
                          verticalSpace(70),
                        ],
                      );
                    }

                    if (state is ProductsError) {
                      return Center(child: Text(state.message))
                          .animate()
                          .fadeIn()
                          .shake(hz: 3, offset: const Offset(5, 0));
                    }

                    return const SizedBox.shrink();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

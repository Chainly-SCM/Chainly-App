import 'package:chainly/config/routes/routes.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/home/data/repos/insights_repo.dart';
import 'package:chainly/feature/home/logic/forecasting_cubit/forecasting_cubit.dart';
import 'package:chainly/feature/home/logic/forecasting_cubit/forecasting_state.dart';
import 'package:chainly/feature/home/data/models/prediction/product_model.dart';
import 'package:chainly/feature/home/logic/insights_cubit.dart/insights_cubit.dart';
import 'package:chainly/feature/home/presentation/screens/customdrawer.dart';
import 'package:flutter/material.dart';
import 'package:chainly/core/Theme/app_text_styles.dart';
import 'package:chainly/feature/home/presentation/screens/all_rising_demands.dart';
import 'package:chainly/feature/home/presentation/widgets/home_header.dart';
import 'package:chainly/feature/home/presentation/widgets/insights_section.dart';
import 'package:chainly/feature/home/presentation/widgets/demand_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
        context.read<InsightsCubit>().getAllInsights();
    context.read<ForecastingCubit>().getTopProducts(3);
    
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // التأكد من إعادة تحميل أول 3 منتجات عند العودة إلى الشاشة
    final route = ModalRoute.of(context);
    if (route != null && route.isCurrent) {
      context.read<ForecastingCubit>().getTopProducts(3);
    }
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      endDrawer: const CustomEndDrawer(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Header
              const HomeHeader(),

              const SizedBox(height: 24),

              /// Welcome Text
              const Text("Welcome Nourhan", style: AppTextStyles.welcomeHome),
              const Text(
                "Ready to manage smarter?",
                style: AppTextStyles.welcomeHome,
              ),
              const SizedBox(height: 24),

              /// Insights
              const Text(
                "Today's Insights",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 12),
                BlocBuilder<InsightsCubit, InsightsState>(
                builder: (context, state) {
                  if (state is InsightsLoading) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                    );
                  } else if (state is InsightsSuccess) {
                    return InsightsSection(insights: state.insights);
                  } else if (state is InsightsFailure) {
                    return Center(child: Text(state.errorMessage));
                  }
                  return InsightsSection(insights: null);
                },
              ),
              const SizedBox(height: 24),

              /// Rising Demands
              const SizedBox(height: 12),
              BlocBuilder<ForecastingCubit, ForecastingState>(
                builder: (context, state) {
                  final cubit = context.read<ForecastingCubit>();
                  final products = cubit.products;

                  if (state is LoadingProducts && products.isEmpty) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                    );
                  }

                  if (products.isNotEmpty) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Rising Demands",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pushNamed(
                                  context,
                                  Routes.allrisingDemand,
                                ).then((_) {
                                  // عند العودة، إعادة تحميل أول 3 منتجات
                                  cubit.getTopProducts(3);
                                });
                              },
                              child: const Text("See all"),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        ...products
                            .take(3)
                            .map(
                              (p) => DemandItem(
                                title: p.name,
                                stock: "In-Stock: ${p.stock}",
                                productId: p.id.toString(),
                                onTap: () =>
                                    cubit.predictOneProduct(p.id.toString()),
                              ),
                            ),
                      ],
                    );
                  }

                  if (state is ProductsError) {
                    return Center(child: Text(state.message));
                  }

                  return const SizedBox.shrink();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

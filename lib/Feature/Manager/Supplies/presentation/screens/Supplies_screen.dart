import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/core/utils/app_pagination_widget.dart';
import 'package:chainly/core/utils/search_widget.dart';
import 'package:chainly/Feature/Manager/Supplies/logic/all_supplies_cubit/all_materials_cubit.dart';
import 'package:chainly/core/helpers/ui_helpers.dart';
import '../widgets/supplies_table_header_widget.dart';
import '../widgets/supply_item_widget.dart';

class SuppliesScreen extends StatefulWidget {
  const SuppliesScreen({super.key});

  @override
  State<SuppliesScreen> createState() => _SuppliesScreenState();
}

class _SuppliesScreenState extends State<SuppliesScreen> {
  int currentPage = 1;
  String searchQuery = '';
  final int pageSize = 10;
  final TextEditingController _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _fetchPage(); // initial load
  }

  void _fetchPage({int page = 1, String query = ''}) {
    setState(() {
      currentPage = page;
      searchQuery = query;
    });
    context.read<AllMaterialsCubit>().loadMaterials(
      pageNumber: page,
      search: query,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              verticalSpace(30),

              SearchBarWidget(
                searchOnText: 'Search Supplies...',
                onSearchChanged: (value) {
                  // reload page 1 whenever query changes
                  _fetchPage(page: 1, query: value.trim());
                },
              ),
              verticalSpace(25),
              Text(
                'Supplies',
                style: AppTextStyles.body1Medium(color: AppColors.black500),
              ),
              verticalSpace(25),

              const SuppliesTableHeaderWidget(),
              const Divider(thickness: 1, height: 20),

              // ---------- Materials list ----------
              Expanded(
                child: BlocBuilder<AllMaterialsCubit, MaterialsState>(
                  builder: (context, state) {
                    if (state is MaterialsLoading && state.oldData.isEmpty) {
                      return centeredCupertinoLoader();
                    }

                    final data = (state is MaterialsLoaded)
                        ? state.data
                        : (state is MaterialsLoading)
                        ? state.oldData
                        : (state is MaterialsError)
                        ? state.oldData
                        : [];

                    if (data.isEmpty) {
                      return Center(
                        child: Text(
                          'No Supplies found',
                          style: AppTextStyles.urbanist16Regular(
                            color: AppColors.grey,
                          ),
                        ),
                      );
                    }

                    return ListView.separated(
                      itemCount: data.length,
                      separatorBuilder: (_, __) => const Divider(
                        thickness: 0.8,
                        height: 20,
                        color: Colors.grey,
                      ),
                      itemBuilder: (context, index) {
                        final item = data[index];
                        return SupplyItemWidget(item: item);
                      },
                    );
                  },
                ),
              ),

              // ---------- Pagination ----------
              BlocBuilder<AllMaterialsCubit, MaterialsState>(
                builder: (context, state) {
                  int totalPages = 1;
                  int currentPage = 1;
                  int totalCount = 0;

                  if (state is MaterialsLoaded) {
                    totalPages = state.totalPages;
                    totalCount = state.totalCount;
                    currentPage = context.read<AllMaterialsCubit>().currentPage;
                  }

                  return AppPagination(
                    currentPage: currentPage,
                    totalPages: totalPages,
                    totalCount: totalCount,
                    pageSize: 10,
                    onPageChanged: (page) {
                      setState(() => currentPage = page);
                      _fetchPage(page: page, query: searchQuery);
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

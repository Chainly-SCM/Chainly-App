import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/core/helpers/ui_helpers.dart';
import 'package:chainly/Feature/Manager/Supplies/logic/supplies_cubit/suppliers_cubit.dart';
import '../widgets/supply_info_header.dart';
import '../widgets/suppliers_card.dart';

class SupplyInfoScreen extends StatefulWidget {
  final int materialId;
  final String name;
  final String carbon;

  const SupplyInfoScreen({
    super.key,
    required this.materialId,
    required this.name,
    required this.carbon,
  });

  @override
  State<SupplyInfoScreen> createState() => _SupplyInfoScreenState();
}

class _SupplyInfoScreenState extends State<SupplyInfoScreen> {
  late final SuppliersCubit cubit;
  late final TextEditingController _searchCtrl;

  String searchQuery = '';
  String sortOrder = 'asc';

  @override
  void initState() {
    super.initState();
    cubit = context.read<SuppliersCubit>();
    _searchCtrl = TextEditingController();

    _fetchPage();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  void _fetchPage({int page = 1, String query = '', String? sort}) {
    searchQuery = query;
    if (sort != null) sortOrder = sort;

    cubit.loadSuppliers(
      materialId: widget.materialId,
      page: page,
      search: searchQuery,
      sortOrder: sortOrder,
    );
  }

  void _toggleSort() {
    final newOrder = sortOrder == 'asc' ? 'desc' : 'asc';
    setState(() => sortOrder = newOrder);
    _fetchPage(page: 1, query: searchQuery, sort: newOrder);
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
              verticalSpace(10),
              SupplyInfoHeader(
                title: widget.name,
                searchCtrl: _searchCtrl,
                onSearchChanged: (value) {
                  _fetchPage(page: 1, query: value.trim());
                },
                onSortToggle: _toggleSort,
              ),
              const SizedBox(height: 20),
              RichText(
                text: TextSpan(
                  style: DefaultTextStyle.of(context).style,
                  children: [
                    const TextSpan(
                      text: 'Supplies Name:\n',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextSpan(
                      text: '${widget.name}\n',
                      style: const TextStyle(color: AppColors.grey),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 5),
              RichText(
                text: TextSpan(
                  style: DefaultTextStyle.of(context).style,
                  children: [
                    const TextSpan(
                      text: 'Carbon Footprint:\n',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextSpan(
                      text: '${widget.carbon}\n',
                      style: const TextStyle(color: AppColors.grey),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: BlocBuilder<SuppliersCubit, SuppliersState>(
                  builder: (context, state) {
                    if (state is SuppliersLoading && state.oldData.isEmpty) {
                      return centeredCupertinoLoader();
                    }

                    final data = (state is SuppliersLoaded)
                        ? state.data
                        : (state is SuppliersLoading)
                        ? state.oldData
                        : (state is SuppliersError)
                        ? state.oldData
                        : [];

                    if (data.isEmpty) {
                      return Center(
                        child: Text(
                          'No Suppliers for this Supply',
                          style: AppTextStyles.urbanist16Regular(
                            color: AppColors.grey,
                          ),
                        ),
                      );
                    }

                    return SuppliersCard(
                      suppliers: cubit.suppliers,
                      currentPage: cubit.currentPage,
                      totalPages: cubit.totalPages,
                      sortOrder: sortOrder,
                      onSortToggle: () {
                        final newOrder = sortOrder == 'asc' ? 'desc' : 'asc';
                        setState(() => sortOrder = newOrder);
                        _fetchPage(page: 1, query: searchQuery, sort: newOrder);
                      },
                      onPageChanged: (page) {
                        _fetchPage(page: page, query: searchQuery);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

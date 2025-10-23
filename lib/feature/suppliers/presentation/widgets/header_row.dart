import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/suppliers/logic/cubit/suppliers_cubit.dart';

class HeaderRow extends StatelessWidget {
  const HeaderRow({super.key});

  @override
  Widget build(BuildContext context) {
    return  Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Supplier",
          style: AppTextStyles.urbanist14Medium(color: AppColors.grey),
        ),
        Row(
          children: [
            Text(
              "Distance",
            style: AppTextStyles.urbanist14Medium(color: AppColors.grey),
            ),
            SizedBox(width: 6),
              IconButton(
                          onPressed: () {
                            // toggle sort via cubit (cubit will reload)
                            context.read<SuppliersCubit>().sortSuppliersByDistance();
                          },
                          icon: const Icon(Icons.swap_vert, size: 18, color: Colors.black38),
                        ),
        
          ],
        ),
      ],
    );
  }
}

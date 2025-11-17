import 'package:chainly/Core/helpers/exports.dart';
import 'package:chainly/Feature/Manager/Suppliers/logic/Suppliers_Cubit/suppliers_cubit.dart';

class HeaderRow extends StatelessWidget {
  const HeaderRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Supplier",
          style: AppTextStyles.urbanist14Medium(
            color: AppColors.grey,
            fontSize: 16,
          ),
        ),
        Row(
          children: [
            Text(
              "Distance",
              style: AppTextStyles.urbanist14Medium(
                color: AppColors.grey,
                fontSize: 16,
              ),
            ),
            IconButton(
              onPressed: () {
                context.read<SuppliersCubit>().sortSuppliersByDistance();
              },
              icon: const Icon(
                Icons.swap_vert,
                size: 20,
                color: Colors.black38,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

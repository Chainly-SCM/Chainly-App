import 'package:chainly/Feature/Manager/Supplies/logic/all_supplies_cubit/all_materials_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SuppliesTableHeaderWidget extends StatelessWidget {
  const SuppliesTableHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AllMaterialsCubit, MaterialsState>(
      builder: (context, state) {
        // Determine current arrow direction
        String currentOrder = 'asc';
        if (state is MaterialsLoaded) currentOrder = state.sortOrder;

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Supply",
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 14,
                color: Colors.black38,
              ),
            ),
            Row(
              children: [
                const Text(
                  "Carbon Footprint",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    color: Colors.black38,
                  ),
                ),
                const SizedBox(width: 4),
                GestureDetector(
                  onTap: () => context.read<AllMaterialsCubit>().toggleSort(),
                  child: Icon(
                    currentOrder == 'asc'
                        ? Icons.arrow_upward
                        : Icons.arrow_downward,
                    size: 16,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(width: 4),
              ],
            ),
          ],
        );
      },
    );
  }
}

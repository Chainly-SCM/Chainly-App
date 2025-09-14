import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/home/presentation/widgets/demand_item.dart';
import 'package:chainly/feature/suppliers/presentation/widgets/app_header.dart';

class RisingDemandsScreen extends StatelessWidget {
  const RisingDemandsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SizedBox(height: 30),
          AppHeader(title: "Importing sheet"),
          SizedBox(height: 30),
          DemandItem(
            title: "Traveller Backpack",
            stock: "In-Stock: 60",
            message: "The demand is expected to increase by 15% tomorrow",
          ),
          DemandItem(
            title: "Small Flap Backpack",
            stock: "In-Stock: 45",
            message: "The demand is expected to increase by 10% next week",
          ),
          DemandItem(
            title: "Laptop Backpack",
            stock: "In-Stock: 30",
            message: "The demand is expected to increase by 20% this weekend",
          ),
          DemandItem(
            title: "Sports Backpack",
            stock: "In-Stock: 25",
            message: "The demand is expected to increase by 12% tomorrow",
          ),
          DemandItem(
            title: "Traveller Backpack",
            stock: "In-Stock: 60",
            message: "The demand is expected to increase by 15% tomorrow",
          ),
          DemandItem(
            title: "Small Flap Backpack",
            stock: "In-Stock: 45",
            message: "The demand is expected to increase by 10% next week",
          ),
          DemandItem(
            title: "Laptop Backpack",
            stock: "In-Stock: 30",
            message: "The demand is expected to increase by 20% this weekend",
          ),
          DemandItem(
            title: "Sports Backpack",
            stock: "In-Stock: 25",
            message: "The demand is expected to increase by 12% tomorrow",
          ),
        ],
      ),
    );
  }
}

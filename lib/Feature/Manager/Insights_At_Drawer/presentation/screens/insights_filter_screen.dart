import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/Feature/Shared/utils/back_screen_header.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/presentation/widgets/date_input_field.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/presentation/widgets/date_validation_error.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/presentation/widgets/filter_actions.dart';

class InsightsFilterScreen extends StatefulWidget {
  final DateTime? initialStartDate;
  final DateTime? initialEndDate;

  const InsightsFilterScreen({
    super.key,
    this.initialStartDate,
    this.initialEndDate,
  });

  @override
  State<InsightsFilterScreen> createState() => _InsightsFilterScreenState();
}

class _InsightsFilterScreenState extends State<InsightsFilterScreen> {
  DateTime? _startDate;
  DateTime? _endDate;

  @override
  void initState() {
    super.initState();
    _startDate = widget.initialStartDate;
    _endDate = widget.initialEndDate;
  }

  Future<void> _selectDate(BuildContext context, bool isStartDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: isStartDate
          ? _startDate ?? DateTime.now()
          : _endDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        if (isStartDate) {
          _startDate = picked;
          if (_endDate != null && _endDate!.isBefore(picked)) {
            _endDate = picked.add(const Duration(days: 1));
          }
        } else {
          _endDate = picked;
          if (_startDate != null && _startDate!.isAfter(picked)) {
            _startDate = picked.subtract(const Duration(days: 1));
          }
        }
      });
    }
  }

  String _formatDateForApi(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}T00:00:00.000Z";
  }

  void _handleApplyFilter() {
    if (_startDate != null && _endDate != null) {
      if (_startDate!.isAfter(_endDate!)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Start date cannot be after end date'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      Navigator.pop(context, {
        'startDate': _formatDateForApi(_startDate!),
        'endDate': _formatDateForApi(_endDate!),
        'startDateDisplay': _startDate,
        'endDateDisplay': _endDate,
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select both start and end dates'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            verticalSpace(25),
            BackScreenHeader(context, text: "Filter Insights"),

            const SizedBox(height: 24),
            Text('Date', style: AppTextStyles.urbanist16Bold()),
            const SizedBox(height: 24),

            DateInputField(
              label: 'Start Date:',
              date: _startDate,
              onTap: () => _selectDate(context, true),
            ),
            const SizedBox(height: 20),

            DateInputField(
              label: 'End Date:',
              date: _endDate,
              onTap: () => _selectDate(context, false),
            ),

            if (_startDate != null &&
                _endDate != null &&
                _startDate!.isAfter(_endDate!))
              const DateValidationError(),
            SizedBox(height: 30),

            FilterActions(
              onCancel: () => Navigator.pop(context),
              onApply: _handleApplyFilter,
            ),
          ],
        ),
      ),
    );
  }
}

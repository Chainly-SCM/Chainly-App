import 'package:chainly/Feature/Manager/Home/data/models/insights/insights_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/Feature/Manager/Home/data/repos/insights_repo.dart';
part 'insights_state.dart';

class InsightsCubit extends Cubit<InsightsState> {
  final InsightsRepo insightsRepo;

  // Last successful fetch time. Static so it survives cubit recreation
  // within the same app process. This prevents repeated fetching when
  // navigating between screens that may recreate the cubit.
  static DateTime? _lastFetched;
  static const Duration _ttl = Duration(minutes: 10);

  InsightsCubit(this.insightsRepo) : super(InsightsInitial());

  Future<void> getAllInsights() async {
    if (state is InsightsSuccess || state is InsightsLoading) return;

    if (_lastFetched != null &&
        DateTime.now().difference(_lastFetched!) < _ttl) {
      return;
    }

    emit(InsightsLoading());
    try {
      final result = await insightsRepo.getAllInsights();
      _lastFetched = DateTime.now();
      emit(InsightsSuccess(result));
    } catch (e) {
      emit(InsightsFailure("No insights found"));
    }
  }
}

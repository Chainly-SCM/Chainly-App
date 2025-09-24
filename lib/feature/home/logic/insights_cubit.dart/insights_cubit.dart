import 'package:chainly/feature/home/data/models/insights/insights_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/feature/home/data/repos/insights_repo.dart';
part 'insights_state.dart';


class InsightsCubit extends Cubit<InsightsState> {
  final InsightsRepo insightsRepo;

  InsightsCubit(this.insightsRepo) : super(InsightsInitial());

  Future<void> getAllInsights() async {
    emit(InsightsLoading());
    try {
      final result = await insightsRepo.getAllInsights();
      emit(InsightsSuccess(result));
    } catch (e) {
      emit(InsightsFailure("No insights found"));
    }
  }
}
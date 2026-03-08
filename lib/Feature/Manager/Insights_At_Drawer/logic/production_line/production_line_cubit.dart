// logic/cubit/production_lines_cubit.dart
import 'package:bloc/bloc.dart';
import 'package:chainly/Feature/Manager/Detection/data/models/product_lines/product_line_model.dart';
import 'package:chainly/Feature/Manager/Detection/data/repos/product_line_repo.dart';
import 'package:chainly/core/error_handling/error_handling.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

part 'production_line_state.dart';

class ProductionLinesCubit extends Cubit<ProductionLinesState> {
  final ProductionLineRepo repo;

  ProductionLinesCubit(this.repo) : super(ProductionLinesInitial());

  Future<void> fetchProductionLines({
    int pageNumber = 1,
    int pageSize = 100, // Increased to get all lines
  }) async {
    emit(ProductionLinesLoading());

    try {
      final response = await repo.getAllProductionLines(
        pageNumber: pageNumber,
        pageSize: pageSize,
      );

      emit(ProductionLinesLoaded(response.items));
    } on DioException catch (e) {
      emit(ProductionLinesError(ApiExceptions.handleError(e).message));
    } catch (e) {
      emit(ProductionLinesError(e.toString()));
    }
  }
}

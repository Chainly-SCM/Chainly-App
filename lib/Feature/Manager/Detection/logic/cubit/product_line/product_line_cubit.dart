import 'package:chainly/Feature/Manager/Detection/data/models/product_lines/product_line_model.dart';
import 'package:chainly/Feature/Manager/Detection/data/repos/product_line_repo.dart';
import 'package:chainly/core/error_handling/error_handling.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'product_line_state.dart';

class ProductionLineCubit extends Cubit<ProductionLineState> {
  final ProductionLineRepo productionLineRepo;

  ProductionLineCubit(this.productionLineRepo) : super(ProductionLineInitial());

  /// Fetch all production lines
  Future<void> fetchProductionLines({
    int pageNumber = 1,
    int pageSize = 10,
  }) async {
    emit(ProductionLineLoading());

    try {
      final response = await productionLineRepo.getAllProductionLines(
        pageNumber: pageNumber,
        pageSize: pageSize,
      );

      emit(ProductionLineLoaded(response));
    } on DioException catch (e) {
      emit(ProductionLineError(ApiExceptions.handleError(e).message));
    } catch (e) {
      emit(ProductionLineError(e.toString()));
    }
  }

  /// Create a new production line
  Future<void> createProductionLine({
    required String lineName,
    required String description,
  }) async {
    emit(ProductionLineCreating());

    try {
      final request = CreateProductLineRequest(
        lineName: lineName,
        description: description,
      );

      final createdLine = await productionLineRepo.createProductionLine(
        request,
      );

      emit(ProductionLineCreated(createdLine));

      // Refresh the list after creating
      await fetchProductionLines();
    } on DioException catch (e) {
      emit(ProductionLineError(ApiExceptions.handleError(e).message));
    } catch (e) {
      emit(ProductionLineError(e.toString()));
    }
  }

  /// Reset to initial state
  void reset() {
    emit(ProductionLineInitial());
  }
}

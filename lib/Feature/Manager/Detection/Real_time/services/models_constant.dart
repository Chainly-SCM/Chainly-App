class ModelConstants {
  static const String cartonModelPath = 'assets/models/carton_model.tflite';
  static const String defectModelPath = 'assets/models/defect_model.tflite';

  static const double cartonConf = 0.5;
  static const double defectConf = 0.25;

  static const int maxDisappear = 12; // frames
  static const double expandRatio = 0.1;

  static const String dbName = 'products.db';
  static const String productsTable = 'products';

  static const bool debugYoloShapes = true;
}


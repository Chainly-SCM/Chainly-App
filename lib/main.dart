import 'package:chainly/core/config/flavor_config.dart';
import 'package:chainly/main_common.dart';

/// Default entry point (Development flavor)
/// Use lib/main_production.dart for production builds
void main() => mainCommon(FlavorConfig.development());

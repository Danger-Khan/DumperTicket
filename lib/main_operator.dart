// Author::ImaadUllahKhanYameen
import 'package:material_ui/material_ui.dart';

import 'app/flavor.dart';
import 'operator/operator_app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  appFlavor = Flavor.operator;
  runApp(const OperatorApp());
}

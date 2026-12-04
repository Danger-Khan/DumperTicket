// Author::ImaadUllahKhanYameen
// Which of the two apps is running. Set once in main_engineer.dart / main_operator.dart.
enum Flavor { engineer, operator }

late final Flavor appFlavor;

bool get isEngineer => appFlavor == Flavor.engineer;
bool get isOperator => appFlavor == Flavor.operator;

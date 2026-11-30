import 'package:hive_ce/hive.dart';

import '../models/class_item.dart';

part 'hive_adapters.g.dart';

/// Lists the Hive models that need generated type adapters.
@GenerateAdapters([AdapterSpec<ClassItem>()])
class HiveAdapters {}

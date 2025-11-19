import 'base_config.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ProdConfig implements BaseConfig {
  @override
  String get apiUrl => dotenv.env['API_URl']!;
}

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:oqsf_flutter_app/app/utils/constants/constants.dart';

part 'client_repository.g.dart';

@RestApi(baseUrl:AppConfigConstants.apiUrlDevelopment)
abstract class ClientRepository{

  factory ClientRepository(Dio dio, {String baseUrl}) = _ClientRepository;
}
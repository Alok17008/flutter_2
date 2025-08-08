import 'package:dio/dio.dart';
import 'bond_model.dart';
import 'detail_model.dart';

class ApiService {
  final Dio dio;
  ApiService(this.dio);

  Future<List<Bond>> fetchBonds() async {
    final response = await dio.get('https://eol122duf9sy4de.m.pipedream.net');
    final data = response.data['data'] as List;
    return data.map((e) => Bond.fromJson(e)).toList();
  }

  Future<BondDetail> fetchBondDetail(String isin) async {
    final response = await dio.get(
      'https://eo61q3zd4heiwke.m.pipedream.net',
      queryParameters: {'isin': isin},
    );
    return BondDetail.fromJson(response.data);
  }
}

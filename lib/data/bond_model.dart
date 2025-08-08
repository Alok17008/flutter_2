import 'package:freezed_annotation/freezed_annotation.dart';

part 'bond_model.freezed.dart';
part 'bond_model.g.dart';

@freezed
class Bond with _$Bond {
  const factory Bond({
    required String isin,
    String? logo,
    String? rating,
    String? companyName,
    List<String>? tags,
  }) = _Bond;

  factory Bond.fromJson(Map<String, dynamic> json) => Bond(
    isin: json['isin'] as String,
    logo: json['logo'] as String?,
    rating: json['rating'] as String?,
    companyName: json['company_name'] as String?,
    tags: (json['tags'] as List?)?.map((e) => e as String).toList(),
  );
}

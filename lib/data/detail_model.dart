import 'package:freezed_annotation/freezed_annotation.dart';

part 'detail_model.freezed.dart';
part 'detail_model.g.dart';

@freezed
class BondDetail with _$BondDetail {
  const factory BondDetail({
    String? logo,
    String? companyName,
    String? description,
    String? isin,
    String? status,
    ProsAndCons? prosAndCons,
    Financials? financials,
    IssuerDetails? issuerDetails,
  }) = _BondDetail;

  factory BondDetail.fromJson(Map<String, dynamic> json) => BondDetail(
    logo: json['logo'] as String?,
    companyName: json['company_name'] as String?,
    description: json['description'] as String?,
    isin: json['isin'] as String?,
    status: json['status'] as String?,
    prosAndCons: json['pros_and_cons'] == null
        ? null
        : ProsAndCons.fromJson(json['pros_and_cons'] as Map<String, dynamic>),
    financials: json['financials'] == null
        ? null
        : Financials.fromJson(json['financials'] as Map<String, dynamic>),
    issuerDetails: json['issuer_details'] == null
        ? null
        : IssuerDetails.fromJson(
            json['issuer_details'] as Map<String, dynamic>,
          ),
  );
}

@freezed
class ProsAndCons with _$ProsAndCons {
  const factory ProsAndCons({List<String>? pros, List<String>? cons}) =
      _ProsAndCons;

  factory ProsAndCons.fromJson(Map<String, dynamic> json) => ProsAndCons(
    pros: (json['pros'] as List?)?.map((e) => e as String).toList(),
    cons: (json['cons'] as List?)?.map((e) => e as String).toList(),
  );
}

@freezed
class Financials with _$Financials {
  const factory Financials({
    List<MonthValue>? ebitda,
    List<MonthValue>? revenue,
  }) = _Financials;

  factory Financials.fromJson(Map<String, dynamic> json) => Financials(
    ebitda: (json['ebitda'] as List?)
        ?.map((e) => MonthValue.fromJson(e as Map<String, dynamic>))
        .toList(),
    revenue: (json['revenue'] as List?)
        ?.map((e) => MonthValue.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
}

@freezed
class MonthValue with _$MonthValue {
  const factory MonthValue({String? month, int? value}) = _MonthValue;

  factory MonthValue.fromJson(Map<String, dynamic> json) =>
      MonthValue(month: json['month'] as String?, value: json['value'] as int?);
}

@freezed
class IssuerDetails with _$IssuerDetails {
  const factory IssuerDetails({
    String? issuerName,
    String? typeOfIssuer,
    String? sector,
    String? industry,
    String? issuerNature,
    String? cin,
    String? leadManager,
    String? registrar,
    String? debentureTrustee,
  }) = _IssuerDetails;

  factory IssuerDetails.fromJson(Map<String, dynamic> json) => IssuerDetails(
    issuerName: json['issuer_name'] as String?,
    typeOfIssuer: json['type_of_issuer'] as String?,
    sector: json['sector'] as String?,
    industry: json['industry'] as String?,
    issuerNature: json['issuer_nature'] as String?,
    cin: json['cin'] as String?,
    leadManager: json['lead_manager'] as String?,
    registrar: json['registrar'] as String?,
    debentureTrustee: json['debenture_trustee'] as String?,
  );
}

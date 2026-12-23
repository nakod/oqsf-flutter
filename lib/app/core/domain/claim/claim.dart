
import 'package:json_annotation/json_annotation.dart';
import 'package:oqsf_flutter_app/app/core/domain/claimer/claimer.dart';

part 'claim.g.dart';

@JsonSerializable()
class ClaimAdd{
  String? firstname;
  String? lastname;
  String? email;
  String? gender;
  String? dateOfBirth;
  String? event_occured_At;
  String? education;
  String? typeOfId;
  String? idNumber;
  String? address;
  String? phone;
  String? region;
  String? institution_id;
  String? claim_category_id;
  String? branch;
  String? account_number;
  String? customer_relationship_id;
  String? request_channel;
  String? response_channel;
  String? claim_object_id;
  String? amountInvolded;
  String? amountCurrency;
  String? short_description;
  String? description;
  String? exceptation;

  ClaimAdd({
    this.firstname,
    this.lastname,
    this.email,
    this.gender,
    this.dateOfBirth,
    this.event_occured_At,
    this.education,
    this.typeOfId,
    this.idNumber,
    this.address,
    this.phone,
    this.region,
    this.institution_id,
    this.claim_category_id,
    this.branch,
    this.account_number,
    this.customer_relationship_id,
    this.request_channel,
    this.response_channel,
    this.claim_object_id,
    this.amountInvolded,
    this.amountCurrency,
    this.short_description,
    this.description,
    this.exceptation
  });

  Map<String,dynamic> toJson() => _$ClaimAddToJson(this);
  factory ClaimAdd.fromJson(Map<String,dynamic> json) =>
      _$ClaimAddFromJson(json);
}

@JsonSerializable()
class Claim {
  Claim({
    this.description,
    this.responseChannel,
    this.claimerExpectation,
    this.currency,
    this.accountNumber,
    this.amountDisputed,
    this.eventOccuredAt,
    this.claimCategoryId,
    this.claimObjetId,
    this.relationshipId,
    this.institutionId
  });

  String? description;
  String? requestChannel;
  String? responseChannel;
  String? claimerExpectation;
  String? currency;
  String? accountNumber;
  dynamic amountDisputed;
  DateTime? eventOccuredAt;
  String? where;
  String? claimCategoryId;
  String? claimObjetId;
  String? relationshipId;
  String? institutionId;

  Map<String,dynamic> toJson() => _$ClaimToJson(this);
  factory Claim.fromJson(Map<String,dynamic> json) =>
      _$ClaimFromJson(json);
}

@JsonSerializable()
class ClaimCategory {

    String? id;
    String? label;
    String? description;

    ClaimCategory({this.label,this.id,this.description});

    Map<String,dynamic> toJson() => _$ClaimCategoryToJson(this);
    factory ClaimCategory.fromJson(Map<String,dynamic> json) =>
        _$ClaimCategoryFromJson(json);
}

@JsonSerializable()
class SeverityLevel{
  String? id;
  String? label;
  String? description;
  String? status;
  String? color;
  List<String>? tags;

  SeverityLevel({
    this.id,
    this.label,
    this.description,
    this.status,
    this.color,
    this.tags
  });

  Map<String,dynamic> toJson() => _$SeverityLevelToJson(this);
  factory SeverityLevel.fromJson(Map<String,dynamic> json) =>
      _$SeverityLevelFromJson(json);
}

@JsonSerializable()
class ClaimObject {
  String? id;
  String? label;
  String? description;
  SeverityLevel? severityLevel;
  String? name;
  ClaimCategory? claimCategory;

  ClaimObject({this.name,this.description,
  this.claimCategory,this.severityLevel,this.id});


  Map<String,dynamic> toJson() => _$ClaimObjectToJson(this);
  factory ClaimObject.fromJson(Map<String,dynamic> json) =>
      _$ClaimObjectFromJson(json);
}

@JsonSerializable()
class Treatment{
  String? id;
  String? note;
  String? solution;
  String? solutionCommunicated;
  String? status;
  String? preventiveMeasured;
  List<Map<String,dynamic>>? workflow;

  Treatment({
    this.id,this.note,this.solution,this.solutionCommunicated,this.status,this.preventiveMeasured,
    this.workflow
  });

  Map<String,dynamic> toJson() => _$TreatmentToJson(this);
  factory Treatment.fromJson(Map<String,dynamic> json) =>
      _$TreatmentFromJson(json);
}

@JsonSerializable()
class Institution{
  String? id;
  String? parentId;
  String? name;
  String? shortName;
  String? currency;
  bool? manyActivePilot;
  List<String>? activePilotsIds;
  InstitutionCategory? institutionCategory;

  Institution({this.name, this.activePilotsIds, this.shortName, this.parentId, this.currency, this.manyActivePilot, this.institutionCategory});

  Map<String,dynamic> toJson() => _$InstitutionToJson(this);
  factory Institution.fromJson(Map<String,dynamic> json) =>
      _$InstitutionFromJson(json);
}

@JsonSerializable()
class InstitutionCategory{
  String? id;
  String? name;
  String? description;

  InstitutionCategory({this.id, this.name,this.description});

  Map<String,dynamic> toJson() => _$InstitutionCategoryToJson(this);
  factory InstitutionCategory.fromJson(Map<String,dynamic> json) =>
      _$InstitutionCategoryFromJson(json);
}

@JsonSerializable()
class ClaimDetail{

  ClaimDetail({
    this.id,
    this.description,
    this.reference,
    this.location,
    this.claimer,
    this.claimCategory,
    this.claimObject,
    this.institution,
    this.workflow,
    this.accountNumber,
    this.requestChannelSlug,
    this.responseChannelSlug,
    this.eventOccuredAt,
    this.claimerExceptation,
    this.amountDisputed,
    this.amountCurrencySlug,
    this.isRevival,
    this.createdAt,
    this.completedAt,
    this.treatments
  });

  String? id;
  String? description;
  String? reference;
  String? location;
  Claimer? claimer;
  ClaimCategory? claimCategory;
  ClaimObject? claimObject;
  Institution? institution;
  List<Map<String,dynamic>>? workflow;
  String? accountNumber;
  String? requestChannelSlug;
  String? responseChannelSlug;
  DateTime? eventOccuredAt;
  String? claimerExceptation;
  String? amountDisputed;
  String? amountCurrencySlug;
  bool? isRevival;
  DateTime? createdAt;
  DateTime? completedAt;
  List<Map<String,dynamic>>? treatments;
  List<Map<String,dynamic>>? attachments;

  Map<String,dynamic> toJson() => _$ClaimDetailToJson(this);
  factory ClaimDetail.fromJson(Map<String,dynamic> json) =>
      _$ClaimDetailFromJson(json);
}

@JsonSerializable()
class CustomerRelationship {
    String? id;
    String? name;

    CustomerRelationship({
      this.id,
      this.name
    });

    Map<String,dynamic> toJson() => _$CustomerRelationshipToJson(this);
    factory CustomerRelationship.fromJson(Map<String,dynamic> json) =>
        _$CustomerRelationshipFromJson(json);
}

@JsonSerializable()
class Currency {
    String? id;
    String? name;
    String? slug;
    String? isoCode;

    Currency({
      this.id,
      this.name,
      this.slug,
      this.isoCode
    });

    Map<String,dynamic> toJson() => _$CurrencyToJson(this);
    factory Currency.fromJson(Map<String,dynamic> json) =>
        _$CurrencyFromJson(json);
}

@JsonSerializable()
class Country{
  String? id;
  String? name;
  String? iso2;
  String? iso3;
  String? numericCode;
  String? phoneCode;
  String? capital;
  String? currency;
  String? currencyName;
  String? currencySymbol;
  String? tld;
  String? native;
  String? region;
  String? subregion;
  String? timezones;
  String? translations;
  String? longitude;
  String? latitude;
  String? emoji;
  String? emojiU;
  bool? flag;
  String? wikiDataId;

  Country({
    this.id,
    this.name,
    this.iso2,
    this.iso3,
    this.numericCode,
    this.phoneCode,
    this.capital,
    this.currency,
    this.currencyName,
    this.currencySymbol,
    this.tld,
    this.native,
    this.region,
    this.subregion,
    this.timezones,
    this.translations,
    this.longitude,
    this.latitude,
    this.emoji,
    this.emojiU,
    this.flag,
    this.wikiDataId
  });

  Map<String,dynamic> toJson() => _$CountryToJson(this);
  factory Country.fromJson(Map<String,dynamic> json) =>
      _$CountryFromJson(json);
}

@JsonSerializable()
class Location {
  String? id;
  String? name;
  String? countryCode;
  String? fipsCode;
  Country? country;
  String? iso2;
  String? type;
  String? latitude;
  String? longitude;
  String? flag;
  String? wikiDataId;

  Location({
    this.id, this.name,
    this.country,this.countryCode,
    this.fipsCode,
    this.iso2, this.type, this.latitude, this.longitude, this.flag,
    this.wikiDataId
  });

  Map<String,dynamic> toJson() => _$LocationToJson(this);
  factory Location.fromJson(Map<String,dynamic> json) =>
      _$LocationFromJson(json);
}

@JsonSerializable()
class Channel {
  String? id;
  String? label;
  String? slug;
  bool? isInput;
  bool? isEditable;
  bool? isOutput;

  Channel({
    this.id, this.label,this.slug,
    this.isInput, this.isEditable, this.isOutput
  });

  Map<String,dynamic> toJson() => _$ChannelToJson(this);
  factory Channel.fromJson(Map<String,dynamic> json) =>
      _$ChannelFromJson(json);
}

@JsonSerializable()
class InitClaimForm {
    List<ClaimCategory>? claimCategories;
    List<ClaimObject>? claimObjects;
    List<Institution>? institutions;
    List<String>? educations;
    List<CustomerRelationship>? relationships;
    List<Currency>? currencies;
    List<InstitutionCategory>? categoryInstitutions;
    List<String>? cardIdTypes;
    List<Channel>? channels;

    InitClaimForm({
      this.claimCategories, this.claimObjects,this.institutions,
      this.educations, this.relationships, this.currencies,
      this.categoryInstitutions,this.cardIdTypes,this.channels
    });

    Map<String,dynamic> toJson() => _$InitClaimFormToJson(this);
    factory InitClaimForm.fromJson(Map<String,dynamic> json) =>
        _$InitClaimFormFromJson(json);
}
// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'claim.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ClaimAdd _$ClaimAddFromJson(Map<String, dynamic> json) => ClaimAdd(
  firstname: json['firstname'] as String?,
  lastname: json['lastname'] as String?,
  email: json['email'] as String?,
  gender: json['gender'] as String?,
  dateOfBirth: json['dateOfBirth'] as String?,
  event_occured_At: json['event_occured_At'] as String?,
  education: json['education'] as String?,
  typeOfId: json['typeOfId'] as String?,
  idNumber: json['idNumber'] as String?,
  address: json['address'] as String?,
  phone: json['phone'] as String?,
  region: json['region'] as String?,
  institution_id: json['institution_id'] as String?,
  claim_category_id: json['claim_category_id'] as String?,
  branch: json['branch'] as String?,
  account_number: json['account_number'] as String?,
  customer_relationship_id: json['customer_relationship_id'] as String?,
  request_channel: json['request_channel'] as String?,
  response_channel: json['response_channel'] as String?,
  claim_object_id: json['claim_object_id'] as String?,
  amountInvolded: json['amountInvolded'] as String?,
  amountCurrency: json['amountCurrency'] as String?,
  short_description: json['short_description'] as String?,
  description: json['description'] as String?,
  exceptation: json['exceptation'] as String?,
);

Map<String, dynamic> _$ClaimAddToJson(ClaimAdd instance) => <String, dynamic>{
  'firstname': instance.firstname,
  'lastname': instance.lastname,
  'email': instance.email,
  'gender': instance.gender,
  'dateOfBirth': instance.dateOfBirth,
  'event_occured_At': instance.event_occured_At,
  'education': instance.education,
  'typeOfId': instance.typeOfId,
  'idNumber': instance.idNumber,
  'address': instance.address,
  'phone': instance.phone,
  'region': instance.region,
  'institution_id': instance.institution_id,
  'claim_category_id': instance.claim_category_id,
  'branch': instance.branch,
  'account_number': instance.account_number,
  'customer_relationship_id': instance.customer_relationship_id,
  'request_channel': instance.request_channel,
  'response_channel': instance.response_channel,
  'claim_object_id': instance.claim_object_id,
  'amountInvolded': instance.amountInvolded,
  'amountCurrency': instance.amountCurrency,
  'short_description': instance.short_description,
  'description': instance.description,
  'exceptation': instance.exceptation,
};

Claim _$ClaimFromJson(Map<String, dynamic> json) =>
    Claim(
        description: json['description'] as String?,
        responseChannel: json['responseChannel'] as String?,
        claimerExpectation: json['claimerExpectation'] as String?,
        currency: json['currency'] as String?,
        accountNumber: json['accountNumber'] as String?,
        amountDisputed: json['amountDisputed'],
        eventOccuredAt: json['eventOccuredAt'] == null
            ? null
            : DateTime.parse(json['eventOccuredAt'] as String),
        claimCategoryId: json['claimCategoryId'] as String?,
        claimObjetId: json['claimObjetId'] as String?,
        relationshipId: json['relationshipId'] as String?,
        institutionId: json['institutionId'] as String?,
      )
      ..requestChannel = json['requestChannel'] as String?
      ..where = json['where'] as String?;

Map<String, dynamic> _$ClaimToJson(Claim instance) => <String, dynamic>{
  'description': instance.description,
  'requestChannel': instance.requestChannel,
  'responseChannel': instance.responseChannel,
  'claimerExpectation': instance.claimerExpectation,
  'currency': instance.currency,
  'accountNumber': instance.accountNumber,
  'amountDisputed': instance.amountDisputed,
  'eventOccuredAt': instance.eventOccuredAt?.toIso8601String(),
  'where': instance.where,
  'claimCategoryId': instance.claimCategoryId,
  'claimObjetId': instance.claimObjetId,
  'relationshipId': instance.relationshipId,
  'institutionId': instance.institutionId,
};

ClaimCategory _$ClaimCategoryFromJson(Map<String, dynamic> json) =>
    ClaimCategory(
      label: json['label'] as String?,
      id: json['id'] as String?,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$ClaimCategoryToJson(ClaimCategory instance) =>
    <String, dynamic>{
      'id': instance.id,
      'label': instance.label,
      'description': instance.description,
    };

SeverityLevel _$SeverityLevelFromJson(Map<String, dynamic> json) =>
    SeverityLevel(
      id: json['id'] as String?,
      label: json['label'] as String?,
      description: json['description'] as String?,
      status: json['status'] as String?,
      color: json['color'] as String?,
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$SeverityLevelToJson(SeverityLevel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'label': instance.label,
      'description': instance.description,
      'status': instance.status,
      'color': instance.color,
      'tags': instance.tags,
    };

ClaimObject _$ClaimObjectFromJson(Map<String, dynamic> json) => ClaimObject(
  name: json['name'] as String?,
  description: json['description'] as String?,
  claimCategory: json['claimCategory'] == null
      ? null
      : ClaimCategory.fromJson(json['claimCategory'] as Map<String, dynamic>),
  severityLevel: json['severityLevel'] == null
      ? null
      : SeverityLevel.fromJson(json['severityLevel'] as Map<String, dynamic>),
  id: json['id'] as String?,
)..label = json['label'] as String?;

Map<String, dynamic> _$ClaimObjectToJson(ClaimObject instance) =>
    <String, dynamic>{
      'id': instance.id,
      'label': instance.label,
      'description': instance.description,
      'severityLevel': instance.severityLevel,
      'name': instance.name,
      'claimCategory': instance.claimCategory,
    };

Treatment _$TreatmentFromJson(Map<String, dynamic> json) => Treatment(
  id: json['id'] as String?,
  note: json['note'] as String?,
  solution: json['solution'] as String?,
  solutionCommunicated: json['solutionCommunicated'] as String?,
  status: json['status'] as String?,
  preventiveMeasured: json['preventiveMeasured'] as String?,
  workflow: (json['workflow'] as List<dynamic>?)
      ?.map((e) => e as Map<String, dynamic>)
      .toList(),
);

Map<String, dynamic> _$TreatmentToJson(Treatment instance) => <String, dynamic>{
  'id': instance.id,
  'note': instance.note,
  'solution': instance.solution,
  'solutionCommunicated': instance.solutionCommunicated,
  'status': instance.status,
  'preventiveMeasured': instance.preventiveMeasured,
  'workflow': instance.workflow,
};

Institution _$InstitutionFromJson(Map<String, dynamic> json) => Institution(
  name: json['name'] as String?,
  activePilotsIds: (json['activePilotsIds'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  shortName: json['shortName'] as String?,
  parentId: json['parentId'] as String?,
  currency: json['currency'] as String?,
  manyActivePilot: json['manyActivePilot'] as bool?,
  institutionCategory: json['institutionCategory'] == null
      ? null
      : InstitutionCategory.fromJson(
          json['institutionCategory'] as Map<String, dynamic>,
        ),
)..id = json['id'] as String?;

Map<String, dynamic> _$InstitutionToJson(Institution instance) =>
    <String, dynamic>{
      'id': instance.id,
      'parentId': instance.parentId,
      'name': instance.name,
      'shortName': instance.shortName,
      'currency': instance.currency,
      'manyActivePilot': instance.manyActivePilot,
      'activePilotsIds': instance.activePilotsIds,
      'institutionCategory': instance.institutionCategory,
    };

InstitutionCategory _$InstitutionCategoryFromJson(Map<String, dynamic> json) =>
    InstitutionCategory(
      id: json['id'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$InstitutionCategoryToJson(
  InstitutionCategory instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
};

ClaimDetail _$ClaimDetailFromJson(Map<String, dynamic> json) =>
    ClaimDetail(
        id: json['id'] as String?,
        description: json['description'] as String?,
        reference: json['reference'] as String?,
        location: json['location'] as String?,
        claimer: json['claimer'] == null
            ? null
            : Claimer.fromJson(json['claimer'] as Map<String, dynamic>),
        claimCategory: json['claimCategory'] == null
            ? null
            : ClaimCategory.fromJson(
                json['claimCategory'] as Map<String, dynamic>,
              ),
        claimObject: json['claimObject'] == null
            ? null
            : ClaimObject.fromJson(json['claimObject'] as Map<String, dynamic>),
        institution: json['institution'] == null
            ? null
            : Institution.fromJson(json['institution'] as Map<String, dynamic>),
        workflow: (json['workflow'] as List<dynamic>?)
            ?.map((e) => e as Map<String, dynamic>)
            .toList(),
        accountNumber: json['accountNumber'] as String?,
        requestChannelSlug: json['requestChannelSlug'] as String?,
        responseChannelSlug: json['responseChannelSlug'] as String?,
        eventOccuredAt: json['eventOccuredAt'] == null
            ? null
            : DateTime.parse(json['eventOccuredAt'] as String),
        claimerExceptation: json['claimerExceptation'] as String?,
        amountDisputed: json['amountDisputed'] as String?,
        amountCurrencySlug: json['amountCurrencySlug'] as String?,
        isRevival: json['isRevival'] as bool?,
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt'] as String),
        completedAt: json['completedAt'] == null
            ? null
            : DateTime.parse(json['completedAt'] as String),
        treatments: (json['treatments'] as List<dynamic>?)
            ?.map((e) => e as Map<String, dynamic>)
            .toList(),
      )
      ..attachments = (json['attachments'] as List<dynamic>?)
          ?.map((e) => e as Map<String, dynamic>)
          .toList();

Map<String, dynamic> _$ClaimDetailToJson(ClaimDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'description': instance.description,
      'reference': instance.reference,
      'location': instance.location,
      'claimer': instance.claimer,
      'claimCategory': instance.claimCategory,
      'claimObject': instance.claimObject,
      'institution': instance.institution,
      'workflow': instance.workflow,
      'accountNumber': instance.accountNumber,
      'requestChannelSlug': instance.requestChannelSlug,
      'responseChannelSlug': instance.responseChannelSlug,
      'eventOccuredAt': instance.eventOccuredAt?.toIso8601String(),
      'claimerExceptation': instance.claimerExceptation,
      'amountDisputed': instance.amountDisputed,
      'amountCurrencySlug': instance.amountCurrencySlug,
      'isRevival': instance.isRevival,
      'createdAt': instance.createdAt?.toIso8601String(),
      'completedAt': instance.completedAt?.toIso8601String(),
      'treatments': instance.treatments,
      'attachments': instance.attachments,
    };

CustomerRelationship _$CustomerRelationshipFromJson(
  Map<String, dynamic> json,
) => CustomerRelationship(
  id: json['id'] as String?,
  name: json['name'] as String?,
);

Map<String, dynamic> _$CustomerRelationshipToJson(
  CustomerRelationship instance,
) => <String, dynamic>{'id': instance.id, 'name': instance.name};

Currency _$CurrencyFromJson(Map<String, dynamic> json) => Currency(
  id: json['id'] as String?,
  name: json['name'] as String?,
  slug: json['slug'] as String?,
  isoCode: json['isoCode'] as String?,
);

Map<String, dynamic> _$CurrencyToJson(Currency instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'slug': instance.slug,
  'isoCode': instance.isoCode,
};

Country _$CountryFromJson(Map<String, dynamic> json) => Country(
  id: json['id'] as String?,
  name: json['name'] as String?,
  iso2: json['iso2'] as String?,
  iso3: json['iso3'] as String?,
  numericCode: json['numericCode'] as String?,
  phoneCode: json['phoneCode'] as String?,
  capital: json['capital'] as String?,
  currency: json['currency'] as String?,
  currencyName: json['currencyName'] as String?,
  currencySymbol: json['currencySymbol'] as String?,
  tld: json['tld'] as String?,
  native: json['native'] as String?,
  region: json['region'] as String?,
  subregion: json['subregion'] as String?,
  timezones: json['timezones'] as String?,
  translations: json['translations'] as String?,
  longitude: json['longitude'] as String?,
  latitude: json['latitude'] as String?,
  emoji: json['emoji'] as String?,
  emojiU: json['emojiU'] as String?,
  flag: json['flag'] as bool?,
  wikiDataId: json['wikiDataId'] as String?,
);

Map<String, dynamic> _$CountryToJson(Country instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'iso2': instance.iso2,
  'iso3': instance.iso3,
  'numericCode': instance.numericCode,
  'phoneCode': instance.phoneCode,
  'capital': instance.capital,
  'currency': instance.currency,
  'currencyName': instance.currencyName,
  'currencySymbol': instance.currencySymbol,
  'tld': instance.tld,
  'native': instance.native,
  'region': instance.region,
  'subregion': instance.subregion,
  'timezones': instance.timezones,
  'translations': instance.translations,
  'longitude': instance.longitude,
  'latitude': instance.latitude,
  'emoji': instance.emoji,
  'emojiU': instance.emojiU,
  'flag': instance.flag,
  'wikiDataId': instance.wikiDataId,
};

Location _$LocationFromJson(Map<String, dynamic> json) => Location(
  id: json['id'] as String?,
  name: json['name'] as String?,
  country: json['country'] == null
      ? null
      : Country.fromJson(json['country'] as Map<String, dynamic>),
  countryCode: json['countryCode'] as String?,
  fipsCode: json['fipsCode'] as String?,
  iso2: json['iso2'] as String?,
  type: json['type'] as String?,
  latitude: json['latitude'] as String?,
  longitude: json['longitude'] as String?,
  flag: json['flag'] as String?,
  wikiDataId: json['wikiDataId'] as String?,
);

Map<String, dynamic> _$LocationToJson(Location instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'countryCode': instance.countryCode,
  'fipsCode': instance.fipsCode,
  'country': instance.country,
  'iso2': instance.iso2,
  'type': instance.type,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'flag': instance.flag,
  'wikiDataId': instance.wikiDataId,
};

Channel _$ChannelFromJson(Map<String, dynamic> json) => Channel(
  id: json['id'] as String?,
  label: json['label'] as String?,
  slug: json['slug'] as String?,
  isInput: json['isInput'] as bool?,
  isEditable: json['isEditable'] as bool?,
  isOutput: json['isOutput'] as bool?,
);

Map<String, dynamic> _$ChannelToJson(Channel instance) => <String, dynamic>{
  'id': instance.id,
  'label': instance.label,
  'slug': instance.slug,
  'isInput': instance.isInput,
  'isEditable': instance.isEditable,
  'isOutput': instance.isOutput,
};

InitClaimForm _$InitClaimFormFromJson(Map<String, dynamic> json) =>
    InitClaimForm(
      claimCategories: (json['claimCategories'] as List<dynamic>?)
          ?.map((e) => ClaimCategory.fromJson(e as Map<String, dynamic>))
          .toList(),
      claimObjects: (json['claimObjects'] as List<dynamic>?)
          ?.map((e) => ClaimObject.fromJson(e as Map<String, dynamic>))
          .toList(),
      institutions: (json['institutions'] as List<dynamic>?)
          ?.map((e) => Institution.fromJson(e as Map<String, dynamic>))
          .toList(),
      educations: (json['educations'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      relationships: (json['relationships'] as List<dynamic>?)
          ?.map((e) => CustomerRelationship.fromJson(e as Map<String, dynamic>))
          .toList(),
      currencies: (json['currencies'] as List<dynamic>?)
          ?.map((e) => Currency.fromJson(e as Map<String, dynamic>))
          .toList(),
      categoryInstitutions: (json['categoryInstitutions'] as List<dynamic>?)
          ?.map((e) => InstitutionCategory.fromJson(e as Map<String, dynamic>))
          .toList(),
      cardIdTypes: (json['cardIdTypes'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      channels: (json['channels'] as List<dynamic>?)
          ?.map((e) => Channel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$InitClaimFormToJson(InitClaimForm instance) =>
    <String, dynamic>{
      'claimCategories': instance.claimCategories,
      'claimObjects': instance.claimObjects,
      'institutions': instance.institutions,
      'educations': instance.educations,
      'relationships': instance.relationships,
      'currencies': instance.currencies,
      'categoryInstitutions': instance.categoryInstitutions,
      'cardIdTypes': instance.cardIdTypes,
      'channels': instance.channels,
    };

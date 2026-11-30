/// Response models for the Truth Table Generator API.

/// API Response wrapper.
class TruthtableResponse {
  final String status;
  final dynamic error;
  final TruthtableData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  TruthtableResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory TruthtableResponse.fromJson(Map<String, dynamic> json) => TruthtableResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? TruthtableData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Truth Table Generator API.

class TruthtableData {
  String? expression;
  String? normalized;
  List<String>? variables;
  num? variableCount;
  num? rowCount;
  List<TruthtableDataRowsItem>? rows;
  String? asciiTable;

  TruthtableData({
    this.expression,
    this.normalized,
    this.variables,
    this.variableCount,
    this.rowCount,
    this.rows,
    this.asciiTable,
  });

  factory TruthtableData.fromJson(Map<String, dynamic> json) => TruthtableData(
      expression: json['expression'],
      normalized: json['normalized'],
      variables: (json['variables'] as List?)?.cast<String>(),
      variableCount: json['variableCount'],
      rowCount: json['rowCount'],
      rows: (json['rows'] as List?)?.map((e) => TruthtableDataRowsItem.fromJson(e)).toList(),
      asciiTable: json['asciiTable'],
    );
}

class TruthtableDataRowsItem {
  TruthtableDataRowsItemInputs? inputs;
  num? result;

  TruthtableDataRowsItem({
    this.inputs,
    this.result,
  });

  factory TruthtableDataRowsItem.fromJson(Map<String, dynamic> json) => TruthtableDataRowsItem(
      inputs: json['inputs'] != null ? TruthtableDataRowsItemInputs.fromJson(json['inputs']) : null,
      result: json['result'],
    );
}

class TruthtableDataRowsItemInputs {
  num? A;
  num? B;
  num? C;
  num? D;
  num? N;
  num? O;
  num? R;

  TruthtableDataRowsItemInputs({
    this.A,
    this.B,
    this.C,
    this.D,
    this.N,
    this.O,
    this.R,
  });

  factory TruthtableDataRowsItemInputs.fromJson(Map<String, dynamic> json) => TruthtableDataRowsItemInputs(
      A: json['A'],
      B: json['B'],
      C: json['C'],
      D: json['D'],
      N: json['N'],
      O: json['O'],
      R: json['R'],
    );
}

class TruthtableRequest {
  String expression;

  TruthtableRequest({
    required this.expression,
  });

  Map<String, dynamic> toJson() => {
      'expression': expression,
    };
}

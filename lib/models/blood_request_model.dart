
class BloodRequestModel {
  final String id;
  final String ownerId;
  final String city;
  final String status;
  final String bloodGroup;
  final int units;
  final String hospital;
  final bool isEmergency;
  final DateTime needBefore;
  final String? patientDetails;
  final String? contact;
  final DateTime createdAt;

  BloodRequestModel({
    required this.id,
    required this.ownerId,
    required this.city,
    required this.status,
    required this.bloodGroup,
    required this.units,
    required this.hospital,
    required this.isEmergency,
    required this.needBefore,
    this.patientDetails,
    this.contact,
    required this.createdAt,
  });

  factory BloodRequestModel.fromJson(Map<String, dynamic> json) {
    return BloodRequestModel(
      id: json['id'],
      ownerId: json['ownerId'],
      city: json['city'],
      status: json['status'],
      bloodGroup: json['bloodGroup'],
      units: json['units'],
      hospital: json['hospital'],
      isEmergency: json['isEmergency'],
      needBefore: DateTime.parse(json['needBefore']),
      patientDetails: json['patientDetails'],
      contact: json['contact'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}


class BloodRequestModel {
  final String bloodGroup;
  final int units;
  final String hospital;
  final bool isEmergency;
  final DateTime needBefore;
  final String patientDetails;
  final String contact;
  final DateTime createdAt;

  BloodRequestModel({
    required this.bloodGroup,
    required this.units,
    required this.hospital,
    required this.isEmergency,
    required this.needBefore,
    required this.patientDetails,
    required this.contact,
    required this.createdAt,
  });
}

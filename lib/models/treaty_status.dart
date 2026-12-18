
class TreatyStatus {
  final String countryId;
  final String treatyId;
  final String status;
  final String? actionDate;
  final String? reservation;

  const TreatyStatus({
    required this.countryId,
    required this.treatyId,
    required this.status,
    this.actionDate,
    this.reservation,
  });
}


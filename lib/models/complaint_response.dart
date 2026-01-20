class ComplaintResponse {
  final String complaintId;
  final String status;

  ComplaintResponse({
    required this.complaintId,
    required this.status,
  });

  factory ComplaintResponse.fromJson(Map<String, dynamic> json) {
    return ComplaintResponse(
      complaintId: json['complaintId'],
      status: json['status'],
    );
  }
}

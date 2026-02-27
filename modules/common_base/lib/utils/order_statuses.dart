enum OrderStatuses {
  accepted,
  rejected,
  pending,
  inProgress,
}

extension OrderStatusX on OrderStatuses {
  String get name {
    switch (this) {
      case OrderStatuses.accepted:
        return "ACCEPTED";
      case OrderStatuses.rejected:
        return "REJECTED";
      case OrderStatuses.pending:
        return "PENDING";
      case OrderStatuses.inProgress:
        return "IN_PROGRESS";
    }
  }

  bool get isAccepted => this == OrderStatuses.accepted;
  bool get isRejected => this == OrderStatuses.rejected;
  bool get isPending => this == OrderStatuses.pending;
  bool get isInProgress => this == OrderStatuses.inProgress;
}

OrderStatuses orderStatusFromString(String? value) {
  switch (value) {
    case "ACCEPTED":
      return OrderStatuses.accepted;
    case "PENDING":
      return OrderStatuses.pending;
    case "IN_PROGRESS":
      return OrderStatuses.inProgress;

    default:
      return OrderStatuses.inProgress;
  }
}

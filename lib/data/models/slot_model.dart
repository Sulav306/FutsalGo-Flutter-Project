enum SlotStatus { available, selected, booked }

/// A single time slot, e.g. "18:00", with its current status.
class SlotModel {
  final String time;
  SlotStatus status;

  SlotModel({required this.time, this.status = SlotStatus.available});

  SlotModel copyWith({SlotStatus? status}) {
    return SlotModel(time: time, status: status ?? this.status);
  }
}

/// A selectable date chip, e.g. "OCT 24 THU".
class DateOption {
  final DateTime date;
  final bool isSelected;

  const DateOption({required this.date, this.isSelected = false});

  DateOption copyWith({bool? isSelected}) {
    return DateOption(date: date, isSelected: isSelected ?? this.isSelected);
  }
}

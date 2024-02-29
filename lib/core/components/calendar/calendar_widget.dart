import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";
import "package:table_calendar/table_calendar.dart";
import '../../collection_enums.dart';
import "../../utils/date_time_helper.dart";
import "calendar_event_marker_widget.dart";

class CalendarWidget extends StatefulWidget {
  final CalendarFormat calendarFormat;
  final CalendarFormat selectedCalendarFormat;
  final Map<CalendarFormat, String> availableFormats;
  Function(DateTime?, DateTime?)? onRangeSelection;
  Function(DateTime?)? onSingleDaySelection;
  Function(DateTime?)? onMonthChanged;
  Color? highRiskMarkerColor;
  Color? lowRiskMarkerColor;
  DateTime? selectedDate;
  DateTime? rangeStartDate;
  DateTime? rangeEndDate;
  List<DateTime>? highIntensityDates;
  List<DateTime>? lowIntensityDates;
  bool? isOffline;

  CalendarWidget(
      {Key? key,
      required this.calendarFormat,
      required this.selectedCalendarFormat,
      required this.availableFormats,
      this.highRiskMarkerColor,
      this.onRangeSelection,
      this.onMonthChanged,
      this.onSingleDaySelection,
      this.selectedDate,
      this.rangeStartDate,
      this.isOffline,
      this.rangeEndDate,
      this.highIntensityDates,
      this.lowIntensityDates,
      this.lowRiskMarkerColor})
      : super(key: key);

  @override
  State<CalendarWidget> createState() => _CalendarWidgetState();
}

class _CalendarWidgetState extends State<CalendarWidget> {
  // RangeSelectionMode _rangeSelectionMode = RangeSelectionMode
  //     .enforced; // Can be toggled on/off by long pressing a date
  DateTime? _selectedDay;
  DateTime? _rangeStart;
  DateTime? _rangeEnd;
  DateTime? _focusedDay;
  DateTime kToday = DateTime.now();
  DateTime _previousMonth = DateTime.now();
  CalendarFormat currentSelectedCalendarFormat = CalendarFormat.week;
  ValueNotifier<DateTime> valueNotifierMonth = ValueNotifier(DateTime.now());

  DateTime getLastDayCalendar() {
    DateTime now = DateTime.now();
    int daysInMonth = DateTime(now.year, now.month + 1, 0).day;
    int daysLeftInMonth = daysInMonth - now.day;
    DateTime lastDayCalendar =
        DateTime(now.year, now.month + 2, now.day + daysLeftInMonth + 1);
    return lastDayCalendar;
  }

  RangeSelectionMode getRangeModeSelection() {
    return widget.selectedCalendarFormat == CalendarFormat.week
        ? RangeSelectionMode.toggledOff
        : RangeSelectionMode
            .toggledOn; // Can be toggled on/off by longpressing a date
  }

  DateTime convertDateFormatSelectedDate(DateTime selectedDay) {
    DateTime currentDateWithoutTime =
        DateTime(selectedDay.year, selectedDay.month, selectedDay.day);
    return currentDateWithoutTime;
  }

  DateTime getCurrentDateWithoutTime() {
    DateTime currentDate = DateTime.now();
    DateTime currentDateWithoutTime =
        DateTime(currentDate.year, currentDate.month, currentDate.day);
    return currentDateWithoutTime;
  }

  @override
  void initState() {
    super.initState();
    _focusedDay = DateTime.now();
    _selectedDay = _focusedDay;
  }

  void selectSingleDay(DateTime selectedDay, DateTime focusedDay) {
    if (!isSameDay(_selectedDay, selectedDay)) {
      setState(() {
        _selectedDay = selectedDay;
        _focusedDay = focusedDay;
        _rangeStart = null; // Important to clean those
        _rangeEnd = null;
        widget.onSingleDaySelection?.call(selectedDay);
      });
    }
  }

  void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    if (widget.isOffline == true) {
      if (getCurrentDateWithoutTime() ==
          convertDateFormatSelectedDate(selectedDay)) {
        selectSingleDay(selectedDay, focusedDay);
      }
    } else {
      selectSingleDay(selectedDay, focusedDay);
    }
  }

  void _onRangeSelected(DateTime? start, DateTime? end, DateTime focusedDay) {
    setState(() {
      _selectedDay = null;
      _focusedDay = focusedDay;
      _rangeStart = start;
      _rangeEnd = end;
      if (end != null) {
        widget.onRangeSelection?.call(start, end);
      }
    });
  }

  List<dynamic> _getEventsForDay(DateTime day) {
    // Implementation example
    return [];
  }

  List<DateTime> daysInRange(DateTime first, DateTime last) {
    final dayCount = last.difference(first).inDays + 1;
    return List.generate(
      dayCount,
      (index) => DateTime.utc(first.year, first.month, first.day + index),
    );
  }

  bool isSameDay(DateTime? a, DateTime? b) {
    if (a == null || b == null) {
      return false;
    }
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  @override
  void dispose() {
    super.dispose();
  }

  CalendarEventType checkEventType(DateTime targetDate) {
    if (widget.selectedCalendarFormat == CalendarFormat.week) {
      if (_selectedDay != null &&
          targetDate ==
              DateTime(
                  _selectedDay!.year, _selectedDay!.month, _selectedDay!.day)) {
        return CalendarEventType.noIntensity;
      }
    } else {
      if (_rangeStart != null &&
          targetDate ==
              DateTime(
                  _rangeStart!.year, _rangeStart!.month, _rangeStart!.day)) {
        return CalendarEventType.noIntensity;
      }

      if (_rangeEnd != null &&
          targetDate ==
              DateTime(_rangeEnd!.year, _rangeEnd!.month, _rangeEnd!.day)) {
        return CalendarEventType.noIntensity;
      }

      if (_rangeStart != null &&
          _rangeEnd != null &&
          targetDate.isAfter(DateTime(
              _rangeStart!.year, _rangeStart!.month, _rangeStart!.day)) &&
          targetDate.isBefore(
              DateTime(_rangeEnd!.year, _rangeEnd!.month, _rangeEnd!.day))) {
        return CalendarEventType.noIntensity;
      }
    }
    if (checkEventHighRisk(targetDate) == true) {
      return CalendarEventType.highIntensity;
    } else if (checkEventLowRisk(targetDate) == true) {
      return CalendarEventType.lowIntensity;
    } else {
      return CalendarEventType.noIntensity;
    }
  }

  bool? checkEventHighRisk(DateTime targetDate) {
    return widget.highIntensityDates != null
        ? widget.highIntensityDates?.any((item) => item == targetDate)
        : false;
  }

  bool? checkEventLowRisk(DateTime targetDate) {
    return widget.lowIntensityDates != null
        ? widget.lowIntensityDates?.any((item) => item == targetDate)
        : false;
  }

  bool isSameMonth(DateTime previousMonthDate, DateTime nextMonthDate) {
    return previousMonthDate.month == nextMonthDate.month &&
        previousMonthDate.year == nextMonthDate.year;
  }

  @override
  Widget build(BuildContext context) {
    if (currentSelectedCalendarFormat != widget.selectedCalendarFormat) {
      _rangeStart = widget.selectedCalendarFormat == CalendarFormat.month
          ? widget.rangeStartDate
          : null;
      _rangeEnd = widget.selectedCalendarFormat == CalendarFormat.month
          ? widget.rangeEndDate
          : null;
      _selectedDay = widget.selectedCalendarFormat == CalendarFormat.week
          ? widget.selectedDate
          : null;
      _focusedDay = widget.selectedDate ?? DateTime.now();
      _previousMonth = DateTime.now();
      currentSelectedCalendarFormat = widget.selectedCalendarFormat;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
            padding: const EdgeInsets.only(bottom: Constants.kSize16),
            child: ValueListenableBuilder<DateTime>(
              valueListenable: valueNotifierMonth,
              builder: (context, value, child) {
                return Text(
                  DateTimeHelper.getSelectedDateCalendar(
                      valueNotifierMonth.value),
                  style: AppFonts.georamaMedium14,
                );
              },
            )),
        TableCalendar<dynamic>(
          onPageChanged: (month) {
            if (!isSameMonth(_previousMonth, month)) {
              widget.onMonthChanged?.call(month);
              setState(() {
                _rangeStart = null;
                _rangeEnd = null;
                _selectedDay = null;
                _focusedDay = month;
              });
            }
            _previousMonth = month;
            valueNotifierMonth.value = month;
          },
          rowHeight: Constants.kSize50,
          daysOfWeekHeight: Constants.kSize40,
          firstDay: kToday,
          lastDay: getLastDayCalendar(),
          focusedDay: _focusedDay ?? DateTime.now(),
          headerVisible: false,
          selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
          rangeStartDay: widget.selectedCalendarFormat == CalendarFormat.month
              ? _rangeStart
              : null,
          rangeEndDay: widget.selectedCalendarFormat == CalendarFormat.month
              ? _rangeEnd
              : null,
          calendarFormat: widget.calendarFormat,
          availableCalendarFormats: widget.availableFormats,
          rangeSelectionMode: getRangeModeSelection(),
          eventLoader: _getEventsForDay,
          weekendDays: const [DateTime.sunday],
          onDaySelected: _onDaySelected,
          onRangeSelected: _onRangeSelected,
          calendarBuilders: CalendarBuilders(
            dowBuilder: (contexct, day) {
              switch (day.weekday) {
                case DateTime.monday:
                  return CalendarWeekDayView(
                      calendarWeekDay: CalendarWeekDay.monday);
                case DateTime.tuesday:
                  return CalendarWeekDayView(
                      calendarWeekDay: CalendarWeekDay.tuesday);
                case DateTime.wednesday:
                  return CalendarWeekDayView(
                      calendarWeekDay: CalendarWeekDay.wednesday);
                case DateTime.thursday:
                  return CalendarWeekDayView(
                      calendarWeekDay: CalendarWeekDay.thursday);
                case DateTime.friday:
                  return CalendarWeekDayView(
                      calendarWeekDay: CalendarWeekDay.friday);
                case DateTime.saturday:
                  return CalendarWeekDayView(
                      calendarWeekDay: CalendarWeekDay.saturday);
                case DateTime.sunday:
                  return CalendarWeekDayView(
                      calendarWeekDay: CalendarWeekDay.saturday,
                      weekDayStyle: AppFonts.georamaSemiBold12.copyWith(
                          color: context
                              .getColor(AppColor.primary_disabled_grey)));
                default:
                  return SizedBox();
              }
            },
            markerBuilder: (context, date, _) {
              switch (
                  checkEventType(DateTime(date.year, date.month, date.day))) {
                case CalendarEventType.highIntensity:
                  return CalendarEventMarkerWidget(
                      eventDate: date,
                      markerColor: widget.highRiskMarkerColor ??
                          context.getColor(AppColor.primary_red_background3));
                case CalendarEventType.lowIntensity:
                  return CalendarEventMarkerWidget(
                      eventDate: date,
                      markerColor: widget.lowRiskMarkerColor ??
                          context.getColor(AppColor.secondary_orange_light));
                case CalendarEventType.noIntensity:
                  return SizedBox();
              }
            },
          ),
          calendarStyle: CalendarStyle(
              canMarkersOverflow: false,
              outsideTextStyle: AppFonts.georamaRegular12.copyWith(
                  fontSize: Constants.kSize14,
                  color: context.getColor(AppColor.primary_dark_grey)),
              todayTextStyle: AppFonts.georamaRegular12.copyWith(
                  color: context.getColor(AppColor.primary_dark_grey)),
              rangeStartTextStyle: AppFonts.georamaRegular12
                  .copyWith(color: context.getColor(AppColor.primary_white)),
              rangeEndTextStyle: AppFonts.georamaRegular12
                  .copyWith(color: context.getColor(AppColor.primary_white)),
              todayDecoration: BoxDecoration(
                  color: Colors.transparent,
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: context.getColor(AppColor.secondary_blue))),
              selectedTextStyle: AppFonts.georamaRegular12
                  .copyWith(color: context.getColor(AppColor.primary_white)),
              selectedDecoration: BoxDecoration(
                  color: context.getColor(AppColor.secondary_blue),
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: context.getColor(AppColor.secondary_blue))),
              rangeHighlightColor:
                  context.getColor(AppColor.secondary_light_blue1),
              rangeStartDecoration: BoxDecoration(
                  color: context.getColor(AppColor.secondary_blue),
                  shape: BoxShape.circle),
              rangeEndDecoration: BoxDecoration(
                  color: context.getColor(AppColor.secondary_blue),
                  shape: BoxShape.circle),
              markersAlignment: Alignment.center,
              markerSize: Constants.kSize40,
              weekendTextStyle: AppFonts.georamaRegular12.copyWith(
                  color: context.getColor(AppColor.primary_disabled_grey)),
              holidayTextStyle: AppFonts.georamaRegular12.copyWith(
                  color: context.getColor(AppColor.primary_disabled_grey)),
              holidayDecoration: BoxDecoration(
                  color: Colors.transparent, shape: BoxShape.circle)),
        ),
      ],
    );
  }
}

class CalendarWeekDayView extends StatelessWidget {
  CalendarWeekDay calendarWeekDay;
  TextStyle? weekDayStyle;

  String getWeekDayValue(CalendarWeekDay calendarDaysFormat) {
    switch (calendarDaysFormat) {
      case CalendarWeekDay.monday:
        return "M";
      case CalendarWeekDay.tuesday:
        return "T";
      case CalendarWeekDay.wednesday:
        return "W";
      case CalendarWeekDay.thursday:
        return "T";
      case CalendarWeekDay.friday:
        return "F";
      case CalendarWeekDay.saturday:
        return "S";
      case CalendarWeekDay.sunday:
        return "S";
    }
  }

  CalendarWeekDayView(
      {Key? key, required this.calendarWeekDay, this.weekDayStyle})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(getWeekDayValue(calendarWeekDay),
          style: weekDayStyle ?? AppFonts.georamaSemiBold12),
    );
  }
}

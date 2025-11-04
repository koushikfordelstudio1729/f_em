import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

final showCompletedDateRangeProvider = StateProvider<bool>((ref) => false);
final completedFromDateProvider = StateProvider<DateTime?>((ref) => null);
final completedToDateProvider = StateProvider<DateTime?>((ref) => null);

final completedFromDateTextProvider =
    StateProvider<String?>((ref) => "Select date");
final completedToDateTextProvider =
    StateProvider<String?>((ref) => "Select date");

class CompletedDateContent extends ConsumerStatefulWidget {
  const CompletedDateContent({Key? key}) : super(key: key);

  @override
  _CompletedDateContentState createState() => _CompletedDateContentState();
}

class _CompletedDateContentState extends ConsumerState<CompletedDateContent> {
  @override
  Widget build(BuildContext context) {
    final showDateRange = ref.watch(showCompletedDateRangeProvider);

    return Padding(
      padding: const EdgeInsets.only(left: 5.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Text(
          //   AppLocalizations.of(context)?.date ?? "Date",
          //   style: const TextStyle(
          //     fontSize: 14,
          //     fontWeight: FontWeight.w500,
          //     fontFamily: 'DM Sans',
          //   ),
          // ),
          const SizedBox(height: 12),
          if (showDateRange)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppLocalizations.of(context)?.from ?? "From",
                  style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.brandNeutral900,
                      fontFamily: 'DM Sans'),
                ),
                const SizedBox(height: 8),
                buildDatePickerField(
                    context,
                    ref,
                    AppLocalizations.of(context)?.select_from_date ??
                        "Select from date",
                    true),
                const SizedBox(height: 16),
                Text(
                  AppLocalizations.of(context)?.to ?? "To",
                  style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.brandNeutral900,
                      fontFamily: 'DM Sans'),
                ),
                const SizedBox(height: 8),
                buildDatePickerField(
                    context,
                    ref,
                    AppLocalizations.of(context)?.select_to_date ??
                        "Select to date",
                    false),
              ],
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Text(
                //   AppLocalizations.of(context)?.from ?? "From",
                //   style: const TextStyle(
                //       fontSize: 12,
                //       fontWeight: FontWeight.w600,
                //       color: AppColors.brandNeutral900,
                //       fontFamily: 'DM Sans'),
                // ),
                // const SizedBox(height: 8),
                buildDatePickerField(
                    context,
                    ref,
                    AppLocalizations.of(context)?.select_from_date ??
                        "Select from date",
                    true),
              ],
            ),
          const SizedBox(height: 5),
          Row(
            children: [
              Theme(
                data: ThemeData(
                  checkboxTheme: const CheckboxThemeData(
                    visualDensity: VisualDensity.compact,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ),
                child: Checkbox(
                  value: showDateRange,
                  fillColor: MaterialStateProperty.resolveWith<Color>((states) {
                    if (states.contains(MaterialState.selected)) {
                      return Colors
                          .white; // Keep background white even when selected
                    }
                    return Colors
                        .white; // Keep background white when unselected
                  }),
                  side: MaterialStateBorderSide.resolveWith(
                    (states) => const BorderSide(
                        color: AppColors.brandPrimary600, width: 2),
                  ),
                  checkColor: AppColors.brandPrimary600,
                  onChanged: (value) {
                    ref.read(showCompletedDateRangeProvider.notifier).state =
                        value!;
                    if (!value) {
                      ref.read(completedToDateProvider.notifier).state =
                          DateTime.now();
                      ref.read(completedToDateTextProvider.notifier).state =
                          'Select date';
                    }
                  },
                ),
              ),
              Text(
                  AppLocalizations.of(context)?.search_by_date_range ??
                      "Search by date range",
                  style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColors.brandNeutral900,
                      fontSize: 12,
                      fontFamily: 'DM Sans')),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildDatePickerField(
      BuildContext context, WidgetRef ref, String hintText, bool isStartDate) {
    final dateTextProvider = isStartDate
        ? completedFromDateTextProvider
        : completedToDateTextProvider;

    return TextField(
      onTap: () {
        _showDatePickerBottomSheet(
          context,
          ref,
          isStartDate: isStartDate,
        );
      },
      readOnly: true,
      decoration: InputDecoration(
        hintText: ref.watch(dateTextProvider),
        hintStyle: const TextStyle(
            fontWeight: FontWeight.w500,
            color: AppColors.brandNeutral400,
            fontSize: 14,
            fontFamily: 'DM Sans'),
        suffixIcon: Transform.scale(
          scale: 0.5, // Adjust scale factor as needed
          child: SvgPicture.asset(
            AppIcons.calendarIcon,
            color: AppColors.brandNeutral400,
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: const BorderSide(
            color: Colors.grey,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: const BorderSide(
            color: Colors.grey,
          ),
        ),
      ),
    );
  }

  void _showDatePickerBottomSheet(BuildContext context, WidgetRef ref,
      {required bool isStartDate}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
      ),
      builder: (BuildContext context) {
        DateTime? selectedDate = isStartDate
            ? ref.read(completedFromDateProvider)
            : ref.read(completedToDateProvider);

        selectedDate ??= DateTime.now();
        DateTime focusedDate = selectedDate;

        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return SingleChildScrollView(
              child: Container(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                        AppLocalizations.of(context)?.select_date ??
                            "Select Date",
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: AppColors.brandNeutral400,
                          fontFamily: 'DM Sans',
                        )),
                    const SizedBox(height: 8),
                    TableCalendar(
                      firstDay: DateTime(2000),
                      lastDay: DateTime.now(),
                      focusedDay: focusedDate,
                      selectedDayPredicate: (day) =>
                          isSameDay(day, selectedDate),
                      onDaySelected: (newSelectedDate, newFocusedDate) {
                        if (!newSelectedDate.isAfter(DateTime.now())) {
                          setModalState(() {
                            selectedDate = newSelectedDate;
                            focusedDate = newFocusedDate;
                          });
                        }
                      },
                      calendarStyle: const CalendarStyle(
                        todayDecoration: BoxDecoration(
                          color: Colors.blueAccent,
                          shape: BoxShape.circle,
                        ),
                        selectedDecoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.fromBorderSide(
                            BorderSide(
                              color: Colors.orange,
                              width: 2.0,
                            ),
                          ),
                        ),
                        selectedTextStyle: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      headerStyle: const HeaderStyle(
                        titleCentered: true,
                        formatButtonVisible: false,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(
                              AppLocalizations.of(context)?.cancel ?? "Cancel"),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                          ),
                          onPressed: () {
                            if (isStartDate) {
                              ref
                                  .read(completedFromDateProvider.notifier)
                                  .state = selectedDate;
                              final startDate = ref
                                  .read(completedFromDateTextProvider.notifier)
                                  .state = DateFormat(
                                      "yyyy-MM-dd")
                                  .format(selectedDate!);
                              ref
                                  .read(completedFromDateTextProvider.notifier)
                                  .state = startDate;
                            } else {
                              ref.read(completedToDateProvider.notifier).state =
                                  selectedDate;
                              final endDate = ref
                                  .read(completedToDateTextProvider.notifier)
                                  .state = DateFormat(
                                      "yyyy-MM-dd")
                                  .format(selectedDate!);
                              ref
                                  .read(completedToDateTextProvider.notifier)
                                  .state = endDate;
                            }
                            Navigator.pop(context, selectedDate);
                          },
                          child: Text(AppLocalizations.of(context)?.confirm ??
                              "Confirm"),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

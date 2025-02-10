import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:morp_app/constants/app_sizer.dart';
import 'package:morp_app/features/dashboard/view/screen/widget/attandence_card.dart';
import 'package:morp_app/utils/components/texts/my_poppin_rich_text.dart';
import 'package:morp_app/utils/custom_app_bar.dart';

class CalendarController extends GetxController {
  // Current date
  final Rx<DateTime> currentDate = DateTime.now().obs;

  // Attendance data
  final Map<DateTime, String> attendance = {
    // DateTime(2025, 1, 27): "Present",
    // DateTime(2025, 1, 28): "Present",
    // DateTime(2025, 1, 29): "Not Required",
    // DateTime(2025, 1, 30): "Present",
    // DateTime(2025, 1, 31): "Absent",
    DateTime(2025, 2, 1): "Present",
    DateTime(2025, 2, 3): "Present",
    DateTime(2025, 2, 4): "Absent",
    DateTime(2025, 2, 5): "Absent",
    DateTime(2025, 2, 6): "Not Required",
    DateTime(2025, 2, 7): "Not Required",
    DateTime(2025, 2, 8): "Not Required",
    DateTime(2025, 2, 10): "Present",
  };

  // Get all days to display in the current month's grid
  List<DateTime> get daysInMonth {
    final date = currentDate.value;
    final firstDay = DateTime(date.year, date.month, 1);
    final lastDay = DateTime(date.year, date.month + 1, 0);

    // Include days from the previous month to align with the week's start
    final firstDayOfWeek = firstDay.weekday; // Monday = 1, Sunday = 7
    final daysBefore = firstDayOfWeek - 1;

    // Include days from the next month to fill the last row of the calendar
    final lastDayOfWeek = lastDay.weekday;
    final daysAfter = 7 - lastDayOfWeek;

    final start = firstDay.subtract(Duration(days: daysBefore));
    final end = lastDay.add(Duration(days: daysAfter));

    return List.generate(end.difference(start).inDays + 1,
        (index) => DateTime(start.year, start.month, start.day + index));
  }

  // Change month (increment can be +1 for next or -1 for previous)
  void changeMonth(int increment) {
    currentDate.value =
        DateTime(currentDate.value.year, currentDate.value.month + increment);
  }

  // Count days for a specific attendance status
  int countDays(String status) {
    return attendance.values.where((value) => value == status).length;
  }
}

class AttendanceDetailScreen extends StatelessWidget {
  final CalendarController controller = Get.put(CalendarController());

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: const CustomAppBar(
        title: "Attendance",
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Column(
          children: [
            AttendanceCard(
              name: 'Anjali S.',
              jobTitle: 'Maid',
              salary: '800',
              present: 12,
              absent: 2,
              notRequire: 2,
              avatarUrl:
                  'https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=250',
            ),

            SizedBox(height: height * 0.02),

            // Month and Year Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: Icon(Icons.arrow_back_ios, color: Colors.black),
                  onPressed: () => controller.changeMonth(-1),
                ),
                Obx(() {
                  final currentDate = controller.currentDate.value;
                  final monthName = DateFormat('MMMM').format(currentDate);
                  final year = currentDate.year;
                  return Column(
                    children: [
                      Text(
                        monthName,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "$year",
                        style: TextStyle(
                            color: Colors.blueGrey.shade300, fontSize: 14),
                      ),
                    ],
                  );
                }),
                IconButton(
                  icon: Icon(Icons.arrow_forward_ios, color: Colors.black),
                  onPressed: () => controller.changeMonth(1),
                ),
              ],
            ),
            SizedBox(height: 16),
            // Weekday Headers
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildWeekDay("Mon"),
                _buildWeekDay("Tue"),
                _buildWeekDay("Wed"),
                _buildWeekDay("Thu"),
                _buildWeekDay("Fri"),
                _buildWeekDay("Sat"),
                _buildWeekDay("Sun"),
              ],
            ),
            SizedBox(height: 8),
            // Calendar Dates
            Expanded(
              child: Obx(() {
                final days = controller.daysInMonth;
                return GridView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: days.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 7,
                    crossAxisSpacing: 8.0,
                    mainAxisSpacing: 8.0,
                  ),
                  itemBuilder: (context, index) {
                    final day = days[index];
                    final isCurrentMonth =
                        day.month == controller.currentDate.value.month;
                    final attendanceStatus = controller.attendance[day];

                    return Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color:
                            // attendanceStatus == "Present"
                            //     ? Colors.green.withOpacity(0.2)
                            //     : attendanceStatus == "Absent"
                            //     ? Colors.red.withOpacity(0.2)
                            //     : attendanceStatus == "Not Required"
                            //     ? Colors.grey.withOpacity(0.2)
                            //     :
                            Colors.white,
                        border: Border.all(
                          color: day.day == DateTime.now().day &&
                                  day.month == DateTime.now().month &&
                                  day.year == DateTime.now().year
                              ? Colors.orange
                              : Colors.transparent,
                          width: 2,
                        ),
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${day.day}',
                        style: TextStyle(
                            color: isCurrentMonth
                                ? attendanceStatus == "Present"
                                    ? Colors.green
                                    : attendanceStatus == "Absent"
                                        ? Colors.red
                                        : attendanceStatus == "Not Required"
                                            ? Colors.grey
                                            : Colors.black
                                : Colors.white, //Colors.grey.withOpacity(0.5),
                            fontWeight: isCurrentMonth
                                ? FontWeight.w500
                                : FontWeight.normal,
                            fontSize: 16),
                      ),
                    );
                  },
                );
              }),
            ),
            SizedBox(height: 16),
            Divider(thickness: 1, color: Colors.grey.shade300),
            SizedBox(height: 8),

            Row(
              children: [
                SvgPicture.asset('assets/svgs/present_icon.svg'),
                SizedBox(width: width * 0.01),
                MyPoppinRichText(
                  firstText: "Present : ",
                  highlightedText: '12 Days',
                  firstTextColor: Colors.black,
                  highlightedTextColor: Colors.black,
                  fontWeight1: FontWeight.w500,
                  fontWeight2: FontWeight.normal,
                  fontSize: AppSizer.fontSize12,
                ),
              ],
            ),
            SizedBox(height: height * 0.01),
            Row(
              children: [
                SvgPicture.asset('assets/svgs/absent_icon.svg'),
                SizedBox(width: width * 0.01),
                MyPoppinRichText(
                  firstText: "Absent : ",
                  highlightedText: '2 Days',
                  firstTextColor: Colors.black,
                  highlightedTextColor: Colors.black,
                  fontWeight1: FontWeight.w500,
                  fontWeight2: FontWeight.normal,
                  fontSize: AppSizer.fontSize12,
                ),
              ],
            ),
            SizedBox(height: height * 0.01),
            Row(
              children: [
                SvgPicture.asset('assets/svgs/not_require_icon.svg'),
                SizedBox(width: width * 0.01),
                MyPoppinRichText(
                  firstText: "Not Required : ",
                  highlightedText: '2 Days',
                  firstTextColor: Colors.black,
                  highlightedTextColor: Colors.black,
                  fontWeight1: FontWeight.w500,
                  fontWeight2: FontWeight.normal,
                  fontSize: AppSizer.fontSize12,
                ),
              ],
            ),

            SizedBox(height: height * 0.04),

            /// Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                CustomButton(
                  text: "Not Required",
                  colors: [
                    Color(0xFFCCCCCC),
                    Color(0xFFADADAD),
                  ],
                ),
                SizedBox(width: 10),
                CustomButton(
                  text: "Present",
                  colors: [
                    Color(0xFFA8D8B9),
                    Color(0xFF8BCFAD),
                    Color(0xFF6CC5A1),
                  ],
                ),
                SizedBox(width: 10),
                CustomButton(
                  text: "Absent",
                  colors: [
                    Color(0xFFF8B8B5),
                    Color(0xFFF5A09C),
                    Color(0xFFF28A86),
                  ],
                ),
              ],
            ),
            SizedBox(height: height * 0.02),

            // Legend Section
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceAround,
            //   children: [
            //     Obx(() => _buildLegendItem(Colors.green,
            //         "Present : ${controller.countDays("Present")} Days")),
            //     Obx(() => _buildLegendItem(Colors.red,
            //         "Absent : ${controller.countDays("Absent")} Days")),
            //     Obx(() => _buildLegendItem(Colors.grey,
            //         "Not Required : ${controller.countDays("Not Required")} Days")),
            //   ],
            // ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeekDay(String title) {
    return Text(
      title,
      style: TextStyle(
        fontWeight: FontWeight.bold,
        color: Colors.blueGrey.shade300, // Color(0xff8F9BB3),
      ),
    );
  }

  Widget _buildLegendItem(Color color, String text) {
    return Row(
      children: [
        Icon(Icons.circle, size: 12, color: color),
        SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(fontSize: 12, color: Colors.black),
        ),
      ],
    );
  }
}

class CustomButton extends StatelessWidget {
  final String text;
  final List<Color> colors;

  const CustomButton({
    required this.text,
    required this.colors,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 118,
      height: 35,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: 14,
        ),
      ),
    );
  }
}

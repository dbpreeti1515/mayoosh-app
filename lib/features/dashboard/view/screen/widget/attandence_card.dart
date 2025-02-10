import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:morp_app/constants/app_color.dart';
import 'package:morp_app/constants/app_sizer.dart';
import 'package:morp_app/utils/components/custom_image_view.dart';
import 'package:morp_app/utils/components/texts/my_poppin_rich_text.dart';
import 'package:morp_app/utils/components/texts/my_poppins_text.dart';

class AttendanceCard extends StatelessWidget {
  final String name;
  final String jobTitle;
  final String salary;
  final int present;
  final int absent;
  final int? notRequire;
  final String avatarUrl;
  final VoidCallback? onTap;

  const AttendanceCard({
    Key? key,
    required this.name,
    required this.jobTitle,
    required this.salary,
    required this.present,
    required this.absent,
    this.notRequire,
    required this.avatarUrl,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: AppColor.white,
        margin: const EdgeInsets.symmetric(vertical: 8.0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            CustomeImageview(
                                imageUrl: avatarUrl, size: width * 0.05),
                            SizedBox(width: width * 0.04),
                            MyPoppinText16(
                              text: '$name - $jobTitle',
                              fontWeight: FontWeight.w600,
                            ),
                            // Text(
                            //   '$name - $role',
                            //   style: TextStyle(
                            //     fontSize: 16,
                            //     fontWeight: FontWeight.w600,
                            //   ),
                            // ),
                          ],
                        ),
                        MyPoppinRichText(
                          firstText: "₹$salary",
                          highlightedText: ' /month',
                          firstTextColor: AppColor.primaryColor,
                          highlightedTextColor: Colors.black,
                          fontWeight: FontWeight.w500,
                          fontSize: AppSizer.fontSize16,
                        ),
                        // Text(
                        //   '₹$salary / month',
                        //   style: const TextStyle(
                        //     fontSize: 14,
                        //     fontWeight: FontWeight.bold,
                        //     color: Colors.orange,
                        //   ),
                        // ),
                      ],
                    ),
                    SizedBox(height: height * 0.01),
                    Row(
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              SvgPicture.asset('assets/svgs/present_icon.svg'),
                              // const Icon(
                              //   Icons.check_circle,
                              //   color: Colors.green,
                              //   size: 18,
                              // ),
                              SizedBox(width: width * 0.01),
                              MyPoppinRichText(
                                firstText: notRequire == null ? "Present : " : "",
                                highlightedText: '$present Days',
                                firstTextColor: Colors.black,
                                highlightedTextColor: Colors.black,
                                fontWeight1: FontWeight.w500,
                                fontWeight2: FontWeight.normal,
                                fontSize: AppSizer.fontSize12,
                              ),
                              // Text('Present: $present Days'),
                            ],
                          ),
                        ),


                        Expanded(
                          child: Row(
                            mainAxisAlignment: notRequire == null ? MainAxisAlignment.end : MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset('assets/svgs/absent_icon.svg'),
                              // const Icon(
                              //   Icons.cancel,
                              //   color: Colors.red,
                              //   size: 18,
                              // ),
                              SizedBox(width: width * 0.01),
                              MyPoppinRichText(
                                firstText: notRequire == null ? "Absent : " : '',
                                highlightedText: '$absent Day${absent > 1 ? "s" : ""}',
                                firstTextColor: Colors.black,
                                highlightedTextColor: Colors.black,
                                fontWeight1: FontWeight.w500,
                                fontWeight2: FontWeight.normal,
                                fontSize: AppSizer.fontSize12,
                              ),
                              // Text('Absent: $absent Day${absent > 1 ? "s" : ""}'),
                            ],
                          ),
                        ),

                        notRequire == null ? const SizedBox() : Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              SvgPicture.asset('assets/svgs/not_require_icon.svg'),
                              // const Icon(
                              //   Icons.check_circle,
                              //   color: Colors.green,
                              //   size: 18,
                              // ),
                              SizedBox(width: width * 0.01),
                              MyPoppinRichText(
                                firstText: "",
                                highlightedText: '$notRequire Days',
                                firstTextColor: Colors.black,
                                highlightedTextColor: Colors.black,
                                fontWeight1: FontWeight.w500,
                                fontWeight2: FontWeight.normal,
                                fontSize: AppSizer.fontSize12,
                              ),
                              // Text('Present: $present Days'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:morp_app/constants/app_color.dart';
import 'package:morp_app/constants/app_sizer.dart';
import 'package:morp_app/constants/route_constant.dart';
import 'package:morp_app/features/dashboard/view/screen/widget/booking_card.dart';
import 'package:morp_app/utils/components/buttons/custom_button.dart';
import 'package:morp_app/utils/components/custom_image_view.dart';
import 'package:morp_app/utils/components/texts/my_poppin_rich_text.dart';
import 'package:morp_app/utils/components/texts/my_poppins_text.dart';
import 'package:morp_app/utils/custom_app_bar.dart';

class BookingsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: CustomAppBar(title: "Your Bookings", showBackButton: false, ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16.0),
        children: [
           BookingCard(
            profileImage: 'https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=250',
            name: 'Anjali S.',
            jobTitle: 'Maid',
            price: '800',
            experience: '5+ years of experience',
            time: '10:00 AM',
            duration: '2-4 hours',
            rating: 4.8,
            completedJobs: 152,
            isCompleted: false,
            onTap: (){
              context.push(AppRoutes.update_booking_screen);
            },
          ),
          BookingCard(
            profileImage: 'https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=250',
            name: 'Karan',
            jobTitle: 'Cook',
            price: '1200',
            experience: '2+ years of experience',
            time: '11:00 AM',
            duration: '1-2 hours',
            rating: 4.8,
            completedJobs: 152,
            isCompleted: true,//
            onTap: (){ context.push(AppRoutes.update_nanny_screen);},
          ),
          const BookingCard(
            profileImage: 'https://www.gravatar.com/avatar/2c7d99fe281ecd3bcd65ab915bac6dd5?s=250',
            name: 'Anita',
            jobTitle: 'Nanny',
            price: '1000',
            experience: '8+ years of experience',
            time: '09:00 AM',
            duration: '7+ hours',
            rating: 4.8,
            completedJobs: 152,
            isCompleted: false,
          ),
        ],
      ),
    );
  }
}



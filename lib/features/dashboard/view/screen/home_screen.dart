import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:morp_app/constants/app_svgs.dart';
import 'package:morp_app/utils/components/texts/my_poppin_rich_text.dart';

import '../../../../constants/app_sizer.dart';
import '../../../../constants/route_constant.dart';
import '../../../../utils/components/custom_image_view.dart';
import '../../../../utils/components/texts/my_poppins_text.dart';
import 'chat_screen.dart';
import 'dashboard_screen.dart';
import 'location_screen.dart';
import 'notifications_screen.dart';

class HomeScreen extends StatelessWidget {
  final List<Map<String, String>> gridItems = [
    {"title": "Maid", "image": AppSvg.maid},
    {"title": "Cook", "image": AppSvg.cook},
    {"title": "Driver", "image": AppSvg.driver},
    {"title": "Pet", "image": AppSvg.pet},
    {"title": "Elderly Care", "image": AppSvg.elderly_care},
    {"title": "Nanny", "image": AppSvg.nanny},
  ];
  final List<Map<String, String>> items = [
    {
      "heading": "Choose a Service",
      "text": "Select from our wide range of services",
      "image": AppSvg.one
    },
    {
      "heading": "Book an Appointment",
      "text": "Pick a date and time that works fo you",
      "image": AppSvg.two
    },//
    {
      "heading": "Enjoy the Service",
      "text": "Relax while our professionals take care of your home",
      "image": AppSvg.three
    }
  ];
  final List<Map<String, dynamic>> gridItemsClick = [
    {
      "screens": {
        "maid": {
          "title": "Maid",
          "fields": [
            {
              "key": "maid_cleaning_frequency",
              "type": "radio",
              "title": "How often do you need cleaning?",
              "options": ["Daily", "Weekly", "Bi-weekly", "Monthly", "Custom"]
            },
            {
              "key": "maid_rooms_in_home",
              "type": "dropdown",
              "title": "How many rooms are in your home?",
              "options": ["1-2 rooms", "3-4 rooms", "5+ rooms", "7+ rooms"]
            },
            {
              "key": "maid_service_time",
              "type": "time",
              "title": "At what time you need the service?",
            },
            {
              "key": "maid_cleaning_duration",
              "type": "dropdown",
              "title": "Approximate cleaning time needed",
              "options": [
                "Half an hour",
                "1 hour",
                "2 hours",
                "3 hours",
                "More"
              ]
            },
            {
              "key": "maid_bathroom_cleaning",
              "type": "checkbox",
              "title": "Include bathroom cleaning",
              "dropdown_inside": {
                "key": "maid_bathroom_cleaning_checkbox",
                "type": "smalltextbox",
                "title": "Number of bathrooms:",
                "placeholder": "00000"
              }
            },
            {
              "key": "maid_special_instruction",
              "type": "message",
              "title": "Any special instruction",
              "placeholder": "e.g., pet friendly, cleaning products etc."
            }
          ]
        },
        "cook": {
          "title": "Cook",
          "fields": [
            {
              "key": "cook_meal_type",
              "type": "radio",
              "title": "What type of meals do you need?",
              "options": ["Vegetarian", "Non-Vegetarian"]
            },
            {
              "key": "cook_serving_people",
              "type": "dropdown",
              "title": "How many people need to be served?",
              "options": ["1-2 people", "3-4 people", "5-6 people", "7+ people"]
            },
            {
              "key": "cook_meals_per_day",
              "type": "radio",
              "title": "How many meals a day do you require?",
              "options": ["1 meal", "2 meals", "3 meals", "More than 3"]
            },
            {
              "key": "cook_service_time",
              "type": "time",
              "title": "At what time you need the service?"
            },
            {
              "key": "cook_special_instruction",
              "type": "message",
              "title": "Any special instruction",
              "placeholder": "e.g., Jain food"
            }
          ]
        },
        "driver": {
          "title": "Driver",
          "fields": [
            {
              "key": "driver_service_date",
              "type": "date",
              "title": "What date do you need this service?"
            },
            {
              "key": "driver_service_time",
              "type": "time",
              "title": "At what time you need the service?"
            }
          ]
        },
        "pet": {
          "title": "Pet",
          "fields": [
            {
              "key": "pet_type",
              "type": "text",
              "title": "What type of pet do you have?",
              "placeholder": "e.g., Dog, Cat"
            },
            {
              "key": "pet_service_type",
              "type": "dropdown",
              "title": "Type of pet service needed",
              "options": ["Walking", "Grooming", "Bathing", "Pet Sitting"]
            },
            {
              "key": "pet_service_time",
              "type": "time",
              "title": "At what time you need the service?"
            },
            {
              "key": "pet_special_instruction",
              "type": "message",
              "title": "Any special instruction",
              "placeholder": "e.g., My pet is a bit aggressive."
            }
          ]
        },
        "elderly_care": {
          "title": "Elderly Care",
          "fields": [
            {
              "key": "elderly_care_type",
              "type": "dropdown",
              "title": "Type of care required",
              "options": [
                "Full-Time Care",
                "Part-Time Care",
                "Emergency Care",
                "Occasional Assistance"
              ]
            },
            {
              "key": "elderly_care_frequency",
              "type": "radio",
              "title": "Frequency of service needed",
              "options": ["Daily", "Weekly", "Bi-weekly", "Monthly", "Custom"]
            },
            {
              "key": "elderly_care_duration",
              "type": "dropdown",
              "title": "Duration of service required",
              "options": [
                "Half an hour",
                "1-2 hours",
                "3-4 hours",
                "5-6 hours",
                "7+ hours"
              ]
            },
            {
              "key": "elderly_care_mobility_level",
              "type": "radio",
              "title": "Mobility level of the person",
              "options": [
                "Fully Independent",
                "Requires Assistance",
                "Bedridden"
              ]
            },
            {
              "key": "elderly_care_requirements",
              "type": "dropdown",
              "title": "Care Requirements:",
              "options": [
                "Medical Assistance",
                "Meal Preparation",
                "Bathing",
                "Grooming",
                "Exercise Assistance",
                "Companionship"
              ]
            },
            {
              "key": "elderly_care_medical_conditions",
              "type": "text",
              "title": "Does the elder have any medical conditions?",
              "placeholder": "Dementia"
            },
            {
              "key": "elderly_care_special_instruction",
              "type": "message",
              "title": "Any Special Instruction",
              "placeholder": "They are allergic to milk"
            }
          ]
        },
        "nanny": {
          "title": "Nanny",
          "fields": [
            {
              "key": "nanny_child_age",
              "type": "dropdown",
              "title": "Age of the child/children:",
              "options": [
                "Infant (0-1)",
                "Toddler (1-3)",
                "Preschool (3-5)",
                "School Age (6-10)"
              ]
            },
            {
              "key": "nanny_service_type",
              "type": "radio",
              "title": "What kind of service is required?",
              "options": [
                "Full-time Care",
                "Part-time Care",
                "On-call Care",
                "Overnight Stay"
              ]
            },
            {
              "key": "nanny_duration",
              "type": "dropdown",
              "title": "Duration of service required",
              "options": [
                "Half an hour",
                "1-2 hours",
                "3-4 hours",
                "5-6 hours",
                "Full-Day"
              ]
            },
            {
              "key": "nanny_frequency",
              "type": "radio",
              "title": "Frequency of service needed",
              "options": ["Daily", "Weekly", "Bi-weekly", "Monthly", "Custom"]
            },
            {
              "key": "nanny_additional_responsibilities",
              "type": "multicheckbox",
              "title": "Additional responsibilities :",
              "options": [
                "Cooking Meals",
                "Homework Help",
                "Laundry",
                "Playing/Educational Activities"
              ]
            },
            {
              "key": "nanny_special_instruction",
              "type": "message",
              "title": "Any special instructions",
              "placeholder": "e.g., maintain nap schedule"
            }
          ]
        }
      }
    }
  ];

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    final location = 'Jayanagar, Bangalore India';
    void handleAction(String title) {
      // Extract the corresponding screen data
      final selectedScreenData = gridItemsClick[0]
      ["screens"]![title.toLowerCase().replaceAll(" ", "_")];

      if (selectedScreenData != null) {
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(
        //     builder: (context) => GridViewRouteScreen(
        //       screenData: selectedScreenData, // Pass the data here
        //     ),
        //   ),
        // );
      } else {
        print("Unknown action");
      }
    }

    return Scaffold(
      body: SingleChildScrollView(
        padding:  EdgeInsets.only(top: height*0.08,left: width*0.05,right: width*0.05,bottom: 1),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                        color: const Color.fromARGB(255, 255, 112, 67)),
                  ),
                  child: GestureDetector(
                    onTap: () {
                      // Navigator.push(
                      //     context,
                      //     MaterialPageRoute(
                      //         builder: (context) => ProfileScreen()));
                    },
                    child: CustomeImageview(imageUrl: "https://picsum.photos/id/237/200/300"),

                  ),
                ),
                const SizedBox(width: 10),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => LocationScreen()));
                  },
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        MyPoppinRichText(firstText: "Hello, ", highlightedText: "Kiara", ),
                        Row(
                          children: [
                            MyPoppinText(
                              text: location.length > 20
                                  ? "${location.substring(0, 17)}..."
                                  : location,
                              color: Colors.grey,
                            ),
                             const Icon(
                              Icons.arrow_drop_down,
                              size: 20,
                              color: Colors.grey,
                            ),
                          ],
                        ),
                      ],
                    ),
                ),
                const Spacer(),//
                IconButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => NotificationsScreen()));
                  },
                  icon: Stack(
                    clipBehavior: Clip
                        .none, // Ensures the indicator outside the bounds is visible
                    children: [
                      SvgPicture.asset(
                        'assets/svgs/notification.svg',
                        width: MediaQuery.of(context).size.width *
                            0.06, // Responsive width
                        height: MediaQuery.of(context).size.width *
                            0.06, // Responsive height
                      ),
                      Positioned(
                        right: MediaQuery.of(context).size.width *
                            -0.015, // Adjust for horizontal positioning
                        top: MediaQuery.of(context).size.width *
                            -0.015, // Adjust for vertical positioning
                        child: Container(
                          width: MediaQuery.of(context).size.width *
                              0.04, // Circle width
                          height: MediaQuery.of(context).size.width *
                              0.04, // Circle height
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [
                                Color(0xFFFF7043),
                                Color(0xFFFFA726)
                              ], // Gradient colors
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            "5", // Replace with dynamic notification count
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: MediaQuery.of(context).size.width *
                                  0.02, // Responsive text size
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                IconButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => ChatScreen()));
                  },
                  icon: Stack(

                    clipBehavior: Clip
                        .none, // Ensures overlay elements outside bounds are visible
                    children: [
                      SvgPicture.asset(
                        'assets/svgs/chats.svg',
                        width: MediaQuery.of(context).size.width *
                            0.06, // Adjust dynamically based on screen width
                        height: MediaQuery.of(context).size.width *
                            0.06, // Same as width for square aspect ratio
                      ),
                      Positioned(
                        right: MediaQuery.of(context).size.width *
                            0.012, // Adjust dynamically for horizontal positioning
                        top: MediaQuery.of(context).size.width *
                            0.02, // Adjust dynamically for vertical positioning
                        child: SvgPicture.asset(
                          'assets/images/chats_arrow.svg', // Replace with your overlay icon
                          width: MediaQuery.of(context).size.width *
                              0.02, // Adjust the size dynamically
                          height: MediaQuery.of(context).size.width *
                              0.02, // Same as width for square aspect ratio
                        ),
                      ),
                    ],
                  ),

                ),
              ],
            ),
            SizedBox(
                height: height*0.05 ),
            MyPoppinText20(
             text:  "Our Services",
               color: Colors.black,
            ),
            GridView.builder(
              shrinkWrap: true, // Allow grid to shrink and fit its content
              physics:
               NeverScrollableScrollPhysics(), // Disable grid scrolling
              gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: height*0.013,
                crossAxisSpacing: 8,
                childAspectRatio: 0.9,
              ),
              itemCount: gridItems.length,
              itemBuilder: (context, index) {
                final item = gridItems[index];
                return GestureDetector(
                    onTap: () {
                      if(item['title']! == "Maid"){
                        context.push(AppRoutes.maid_screen);
                      }else if (item['title']! == "Cook"){
                        context.push(AppRoutes.cook_screen);
                      }else if (item['title']! == "Driver"){
                        context.push(AppRoutes.driver_screen);
                      }else if (item['title']! == "Pet"){
                        context.push(AppRoutes.pet_screen);
                      }else if (item['title']! == "Elderly Care"){
                        context.push(AppRoutes.elderly_care_screen);
                      }else{
                        context.push(AppRoutes.nanny_screen);
                      }
                    },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: Colors.black45.withOpacity(0.1),

                      )
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(item['image']!, width: width*0.38, height: height*0.09,),

                        const SizedBox(height: 8),
                        MyPoppinText16(
                          text : item["title"]!,

                          fontWeight: FontWeight.w600,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

             SizedBox(height: height*0.06),
            MyPoppinText20(
             text :  "How it Works ?",

            ),
            SizedBox(height: height*0.02,),
            Column(
              children: items.map((item) {
                return Padding(
                  padding:  EdgeInsets.symmetric(vertical: height*0.0051),
                  child: GestureDetector(
                      onTap: () {
                        // item['title']! == "Maid" ? context.push(AppRoutes.maid_screen): (){};
                        // print('------------------------- ${item['title']}');
                      },
                    child: Row(
                      children: [
                        // Circle with gradient, white circle inside, and image
                        SvgPicture.asset(
                          item['image']!
                        ),
                         SizedBox(width: 10),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item["heading"]!,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                item["text"]!,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),

                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: height*0.02,),
          ],
        ),
      ),
    );
  }
}

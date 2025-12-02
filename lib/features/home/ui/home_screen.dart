import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:vcareapp/features/home/ui/widgets/doctors_blue_container.dart';
import 'package:vcareapp/features/home/ui/widgets/doctors_speciality_see_all.dart';
import 'package:vcareapp/features/home/ui/widgets/home_top_bar.dart';
import 'package:vcareapp/features/home/ui/widgets/specializations_list/speciality_list_view.dart';

import '../../../core/helpers/spacing.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body:  SafeArea(
        child: Container(
          width: double.infinity,
          margin: EdgeInsets.fromLTRB(20, 16, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HomeTopBar(),
               DoctorsBlueContainer(),
               verticalSpace(24.h),
               const DoctorsSpecialitySeeAll(),
               SpecialityListView(),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:madunia/core/utils/widgets/custom_txt.dart';
import 'package:madunia/features/all_users/data/models/app_user_model.dart';
import 'package:madunia/features/user_details/presentation/view_model/cubit/user_details_cubit.dart';

class UserOtherDetailsCardItemBody extends StatelessWidget {
  final AppUser? user;
  final int? index;
  const UserOtherDetailsCardItemBody({super.key, this.user, this.index});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Align(
          alignment: Alignment.topRight,
          child: CustomTxt(
            title: context
                .read<UserDetailsCubit>()
                .userOtherDrtailsCategoriess[index!],
            fontWeight: FontWeight.bold,
          ),
        ),

        Align(
          alignment: Alignment.topLeft,
          child: CustomTxt(title: "", fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),

      ],
    );
  }
}

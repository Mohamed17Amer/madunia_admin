import 'package:flutter/material.dart';
import 'package:madunia/features/all_users/data/models/app_user_model.dart';
import 'package:madunia/features/user_details/presentation/view/widgets/user_other_details_card_item_body.dart';
import 'package:madunia/features/user_details/presentation/view/widgets/user_payment_details_card_item_body.dart';
import 'package:madunia/core/utils/widgets/custom_square_card_item_container.dart';

class UserDetailsCardItem extends StatelessWidget {
  final AppUser? user;
  final int? index;
  final String? flag;
  final double? total;
  const UserDetailsCardItem({
    super.key,
    this.user,
    this.index,
    required this.flag,  this.total,
  });

  @override
  Widget build(BuildContext context) {
    return CustomSquareCardItemContainer(
      itemBody: (flag == "payment")
          ? UserPaymentDetailsCardItemBody(user: user!, index: index!, total: total)
          : UserOtherDetailsCardItemBody(user: user!, index: index!),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:madunia/core/helper/helper_funcs.dart';
import 'package:madunia/core/utils/router/app_screens.dart';
import 'package:madunia/core/utils/widgets/custom_square_card_item.dart';
import 'package:madunia/features/adding_debit_ways/presentation/views/widgets/adding_debits_ways_card_item_body.dart';
import 'package:madunia/features/monthly_debits/presentation/view_model/cubit/monthly_transactions_cubit.dart';
class AddingDebitsWaysCardsGridView extends StatelessWidget {
  const AddingDebitsWaysCardsGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            switch (index) {
              case 0:
                navigateToWithGoRouter(
                  context: context,
                  path: AppScreens.allUsersFormonthlyTransactionsScreen,
                  extra: {"isMonthlyDebit": false},
                );
              case 1:
                  navigateToWithGoRouter(
                  context: context,
                  path: AppScreens.allUsersFormonthlyTransactionsScreen,
                  extra: {"isMonthlyDebit": true},
                );
            }
          },

          child: CustomSquareCardItem(
            itemBody: AddingDebitsWaysCardItemBody(index: index),
            flag: "adding_debit_ways",
          ),
        );
      },
      itemCount: context
          .read<MonthlyTransactionsCubit>()
          .addingDebitsWaysList
          .length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 1,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 1.5,
      ),
    );
  }
}

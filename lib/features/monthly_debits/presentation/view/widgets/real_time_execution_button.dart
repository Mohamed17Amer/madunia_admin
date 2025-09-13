import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:madunia/core/utils/widgets/custom_txt.dart';
import 'package:madunia/features/monthly_debits/presentation/view/widgets/adding_debits_dialog.dart';
import 'package:madunia/features/monthly_debits/presentation/view_model/cubit/monthly_transactions_cubit.dart';

class RealTimeExecutionButton extends StatelessWidget {
  const RealTimeExecutionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MonthlyTransactionsCubit, MonthlyTransactionsState>(
      listener: (context, state) {
        if (state is MonthlyTransactionsExecuted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: CustomTxt(title: state.message, fontColor: Colors.white),
              backgroundColor: Colors.green,
            ),
          );
        } else if (state is MonthlyTransactionsError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: CustomTxt(
                title: state.errorMessage,
                fontColor: Colors.white,
              ),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      builder: (context, state) {
        final cubit = context.read<MonthlyTransactionsCubit>();
        final selectedCount = cubit.selectedCount;
        final isExecuting = state is MonthlyTransactionsExecuting;

        if (selectedCount == 0 && !isExecuting) {
          return const SizedBox.shrink();
        }

        return FloatingActionButton.extended(
          onPressed: isExecuting
              ? null
              : () =>
                    AddingDebitsDialog(context: context, isMonthlyDebit: false),
          icon: isExecuting
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.send),
          label: CustomTxt(
            title: isExecuting
                ? "جاري التنفيذ..."
                : "إضافة فورية ($selectedCount)",
            fontColor: Colors.white,
          ),
          backgroundColor: isExecuting ? Colors.grey : Colors.green,
        );
      },
    );
  }
}

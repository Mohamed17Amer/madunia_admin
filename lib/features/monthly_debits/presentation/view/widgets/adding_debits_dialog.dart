import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:madunia/core/utils/widgets/custom_txt_form_field.dart';
import 'package:madunia/features/debit_report/presentation/view_model/cubits/debit_report_cubit/debit_report_cubit.dart';
import 'package:madunia/features/monthly_debits/presentation/view_model/cubit/monthly_transactions_cubit.dart';

class AddingDebitsDialog {
  final BuildContext context;
  final bool isMonthlyDebit;

  AddingDebitsDialog({required this.context, required this.isMonthlyDebit}) {
    _showExecuteDialog(context, isMonthlyDebit);
  }

  void _showExecuteDialog(BuildContext context, bool isMonthlyDebit) {
    final cubit = context.read<MonthlyTransactionsCubit>();
    //    final selectedCount = cubit.selectedCount;

    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: const Color.fromARGB(255, 179, 39, 137),
          shadowColor: Colors.grey,

          // use native Text here to avoid intrinsic-measure problems
          title: const Text(
            "تأكيد تنفيذ المعاملات ",
            style: TextStyle(fontWeight: FontWeight.bold),
            textAlign: TextAlign.right,
          ),
          // Constrain width and rely on Text's wrapping
          content: Directionality(
            textDirection: TextDirection.rtl,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                CustomTxtFormField(
                  labelText: "اسم البيان",
                  hintText: "الرجاء إدخال اسم البيان",
                  maxLines: 1,
                  validator: (value) {
                    return context
                        .read<DebitReportCubit>()
                        .validateTxtFormField(
                          value: value,
                          errorHint: "الرجاء إدخال اسم البيان",
                        );
                  },
                  controller: context
                      .read<DebitReportCubit>()
                      .debitItemNameController,
                ),

                const SizedBox(height: 20),
                CustomTxtFormField(
                  controller: context
                      .read<DebitReportCubit>()
                      .debitItemValueController,
                  labelText: "القيمة بالجنيه",
                  hintText: "الرجاء إدخال القيمة بالجنيه",
                  maxLines: 1,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(4), // Max 4 digits
                  ],
                  validator: (value) {
                    return context
                        .read<DebitReportCubit>()
                        .validateTxtFormField(
                          value: value,
                          errorHint: "الرجاء إدخال القيمة بالجنيه",
                        );
                  },
                ),

                const SizedBox(height: 5),
              ],
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
              child: const Text("إلغاء", style: TextStyle(color: Colors.white)),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();

                if (!isMonthlyDebit) {
                  cubit.executeRealTimeTransactions(
                    recordName: context
                        .read<DebitReportCubit>()
                        .debitItemNameController
                        .text,
                    recordMoneyValue: double.parse(
                      context
                          .read<DebitReportCubit>()
                          .debitItemValueController
                          .text,
                    ),
                    status: "pending",
                    additionalFields: {
                      'isMonthlyDebit': isMonthlyDebit,
                      'executedAt': DateTime.now().toIso8601String(),
                    },
                  );
                } else {

                  cubit.executeMonthlyTransactions(
                      recordName: context
                        .read<DebitReportCubit>()
                        .debitItemNameController
                        .text,
                    recordMoneyValue: double.parse(
                      context
                          .read<DebitReportCubit>()
                          .debitItemValueController
                          .text,
                    ),
                    status: "pending",

                    additionalFields: {
                      'isMonthlyDebit': isMonthlyDebit,
                      'executedAt': DateTime.now().toIso8601String(),
                    },


                  );
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              child: const Text("تأكيد", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }
}

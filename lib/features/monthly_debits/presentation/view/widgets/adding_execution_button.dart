import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:madunia/features/debit_report/presentation/view_model/cubits/debit_report_cubit/debit_report_cubit.dart';
import 'package:madunia/features/monthly_debits/presentation/view/widgets/monthly_execution_button.dart';
import 'package:madunia/features/monthly_debits/presentation/view/widgets/real_time_execution_button.dart';

class AddingExecutionButton extends StatelessWidget {
  final bool isMonthlyDebit;
  const AddingExecutionButton({super.key, required this.isMonthlyDebit});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => DebitReportCubit()),
        //    BlocProvider(create: (context) => UserDetailsCubit()),
      ],
      child: (isMonthlyDebit)
          ? MonthlyExecutionButton()
          : RealTimeExecutionButton(),
    );
  }
}

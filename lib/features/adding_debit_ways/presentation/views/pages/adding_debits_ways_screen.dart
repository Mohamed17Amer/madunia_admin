import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:madunia/core/utils/widgets/custom_scaffold.dart';
import 'package:madunia/features/adding_debit_ways/presentation/views/widgets/adding_debits_ways_cards_grid_view.dart';
import 'package:madunia/features/monthly_debits/presentation/view_model/cubit/monthly_transactions_cubit.dart';

class AddingDebitsWaysScreen extends StatelessWidget {
  const AddingDebitsWaysScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MonthlyTransactionsCubit(),
      child: CustomScaffold(
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CustomScrollView(
            slivers: [
              ..._drawHeader(),
              SliverList(delegate: SliverChildListDelegate(_drawBody())),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _drawHeader() {
    return <Widget>[
      SliverToBoxAdapter(child: SafeArea(child: SizedBox(height: 20))),
      SliverToBoxAdapter(child: SizedBox(height: 20)),
    ];
  }

  List<Widget> _drawBody() {
    return [
      AddingDebitsWaysCardsGridView(),

      SizedBox(height: 5),
    ];
  }
}

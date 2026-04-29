import 'package:farmer/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/weather_bloc.dart';
import '../widgets/day_tile.dart';

class WeatherView extends StatelessWidget {
  const WeatherView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('7 күндүк аба ырайы')),
      body: BlocBuilder<WeatherBloc, WeatherState>(
        builder: (context, state) {
          if (state is WeatherLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is WeatherFetched) {
            return GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 0.8,
              ),
              itemCount: state.forecast.length,
              itemBuilder: (context, index) =>
                  DayTile(day: state.forecast[index]),
            );
          } else if (state is WeatherError) {
            return Center(child: Text(state.message));
          }
          return const Center(child: Text('Маалымат жүктөлө элек'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.mainGreen,
        onPressed: () {
          context.read<WeatherBloc>().add(WeatherEvent.get());
        },
        child: const Icon(
          Icons.refresh,
          color: Colors.white,
        ),
      ),
    );
  }
}

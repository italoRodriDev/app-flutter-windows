import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class StackedAreaChartComponent extends StatelessWidget {
  final List<ChartData> dataSeries1; // Primeira série de dados
  final List<ChartData> dataSeries2; // Segunda série de dados

  const StackedAreaChartComponent({
    Key? key,
    required this.dataSeries1,
    required this.dataSeries2,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SfCartesianChart(
      primaryXAxis: CategoryAxis(), // Define o eixo X como categórico
      primaryYAxis: NumericAxis(), // Define o eixo Y como numérico
      tooltipBehavior: TooltipBehavior(enable: true), // Habilita o tooltip
      legend: Legend(isVisible: true), // Mostra a legenda
      series: _getStackedAreaSeries(), // Define as séries do gráfico
    );
  }

  List<StackedAreaSeries<ChartData, String>> _getStackedAreaSeries() {
    return <StackedAreaSeries<ChartData, String>>[
      StackedAreaSeries<ChartData, String>(
        dataSource: dataSeries1, // Primeira série de dados
        xValueMapper: (ChartData data, _) => data.label, // Mapeia o eixo X
        yValueMapper: (ChartData data, _) => data.value, // Mapeia o eixo Y
        name: 'Série 1', // Nome da série para a legenda
        color: Colors.blue.withOpacity(0.6), // Cor com opacidade
      ),
      StackedAreaSeries<ChartData, String>(
        dataSource: dataSeries2, // Segunda série de dados
        xValueMapper: (ChartData data, _) => data.label,
        yValueMapper: (ChartData data, _) => data.value,
        name: 'Série 2',
        color: Colors.green.withOpacity(0.6),
      ),
    ];
  }
}

// Classe de dados para cada ponto do gráfico
class ChartData {
  final String label;
  final double value;

  ChartData(this.label, this.value);
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class DonutChartComponent extends StatelessWidget {
  final List<double> values; // Lista de valores para o gráfico
  final List<String> labels; // Lista de labels para o gráfico
  final List<Color> colors; // Lista de cores para cada fatia

  const DonutChartComponent({
    Key? key,
    required this.values,
    required this.labels,
    required this.colors,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SfCircularChart(
        series: _getDoughnutSeries(),
        tooltipBehavior: TooltipBehavior(enable: true), // Habilita o tooltip
      ),
    );
  }

  // Gera as séries do gráfico de anel
  List<DoughnutSeries<_PieData, String>> _getDoughnutSeries() {
    List<_PieData> donutData = List.generate(values.length, (index) {
      return _PieData(
          labels[index], values[index].toPrecision(0), colors[index]);
    });

    return <DoughnutSeries<_PieData, String>>[
      DoughnutSeries<_PieData, String>(
        dataSource: donutData, // Dados do gráfico
        xValueMapper: (_PieData data, _) => data.label, // Mapeia o label
        yValueMapper: (_PieData data, _) => data.value, // Mapeia o valor
        pointColorMapper: (_PieData data, _) => data.color, // Mapeia a cor
        dataLabelSettings: const DataLabelSettings(
          isVisible: true, // Exibe os rótulos no gráfico
          labelPosition: ChartDataLabelPosition.outside, // Posição dos rótulos
          textStyle: TextStyle(
              fontSize: 12, fontWeight: FontWeight.bold), // Estilo do texto
        ),
        innerRadius: '50%', // Define o raio interno para criar o efeito de anel
        enableTooltip:
            true, // Habilita a exibição de informações ao passar o mouse
      ),
    ];
  }
}

// Classe para armazenar os dados de cada fatia do anel
class _PieData {
  final String label;
  final double value;
  final Color color;

  _PieData(this.label, this.value, this.color);
}

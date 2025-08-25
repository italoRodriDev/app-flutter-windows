import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class RadialBarChartComponent extends StatelessWidget {
  final List<double> values; // Lista de valores para as barras radiais
  final List<String> labels; // Lista de labels para o gráfico
  final List<Color> colors; // Lista de cores para cada barra

  // O construtor agora recebe a lista de cores
  const RadialBarChartComponent({
    Key? key,
    required this.values,
    required this.labels,
    required this.colors, // Lista de cores para as barras
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SfCircularChart(
        series: _getRadialBarSeries(),
        tooltipBehavior: TooltipBehavior(enable: true), // Habilita o tooltip
        legend: Legend(
          isVisible: true, // Habilita a legenda
          position: LegendPosition.right,
        ),
      ),
    );
  }

  // Gera as séries do gráfico radial
  List<RadialBarSeries<_RadialData, String>> _getRadialBarSeries() {
    // Encontra o maior valor
    double maxValue = values.reduce((a, b) => a > b ? a : b);
    // Normaliza os valores para que eles ocupem a faixa de 0 a 100
    List<_RadialData> radialData = List.generate(values.length, (index) {
      // Normaliza o valor para que o maior valor seja igual a 100
      double normalizedValue = (values[index]);
      return _RadialData(
        labels[index],
        double.parse(normalizedValue.toStringAsFixed(0)), // Arredonda o valor
        colors[index],
      );
    });
    return <RadialBarSeries<_RadialData, String>>[
      RadialBarSeries<_RadialData, String>(
        dataSource: radialData, // Dados do gráfico
        xValueMapper: (_RadialData data, _) => data.label, // Mapeia o label
        yValueMapper: (_RadialData data, _) => data.value, // Mapeia o valor
        maximumValue: 100, // Valor máximo (ajuste conforme necessário)
        radius: '100%', // Raio das barras
        innerRadius:
            '80%', // Raio interno (para criar uma aparência de círculo)
        dataLabelSettings: const DataLabelSettings(
          isVisible: false, // Exibe os rótulos dentro das barras
          labelPosition: ChartDataLabelPosition
              .inside, // Posição dos rótulos dentro das barras
          textStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ), // Estilo do texto
        ),
        enableTooltip:
            true, // Habilita a exibição de informações ao passar o mouse
        pointColorMapper: (_RadialData data, _) => data.color, // Mapeia a cor
      ),
    ];
  }
}

// Classe para armazenar os dados de cada barra radial
class _RadialData {
  final String label;
  final double value;
  final Color color; // A cor de cada barra

  _RadialData(this.label, this.value, this.color);
}

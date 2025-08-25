import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class LineChartComponent extends StatelessWidget {
  final List<double> values; // Lista de valores para o gráfico
  final List<String> labels; // Lista de labels para o eixo X
  final List<Color> colors; // Lista de cores para cada fatia

  // O construtor recebe as listas de valores e labels
  const LineChartComponent({
    Key? key,
    required this.values,
    required this.labels,
    required this.colors,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SfCartesianChart(
        primaryXAxis: CategoryAxis(), // Eixo X como categoria (labels)
        primaryYAxis: NumericAxis(), // Eixo Y com valores numéricos
        series: _getLineSeries(),
      ),
    );
  }

  // Gera as séries de linhas para o gráfico
  List<LineSeries<_ChartData, String>> _getLineSeries() {
    List<_ChartData> chartData = List.generate(values.length, (index) {
      return _ChartData(labels[index], values[index]);
    });

    return <LineSeries<_ChartData, String>>[
      LineSeries<_ChartData, String>(
        dataSource: chartData, // Dados do gráfico
        xValueMapper: (_ChartData data, _) =>
            data.label, // Mapeia o label para o eixo X
        yValueMapper: (_ChartData data, _) =>
            data.value, // Mapeia o valor para o eixo Y
        color: colors[0], // Cor da linha
        width: 3, // Largura da linha
        markerSettings: MarkerSettings(
          isVisible: true, // Exibe os marcadores nos pontos de dados
          color: colors[1], // Cor dos marcadores
          shape: DataMarkerType.circle, // Forma do marcador
        ),
      ),
    ];
  }
}

// Classe para armazenar os dados de cada ponto
class _ChartData {
  final String label;
  final double value;

  _ChartData(this.label, this.value);
}

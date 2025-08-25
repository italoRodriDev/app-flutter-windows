class DateHelper {
  // Função para obter os últimos 7 dias como lista de rótulos formatados
  List<String> getLast7Days() {
    List<String> last7Days = [];
    DateTime today = DateTime.now();

    for (int i = 6; i >= 0; i--) {
      DateTime date = today.subtract(Duration(days: i));
      last7Days.add(formatDate(date));
    }

    return last7Days;
  }

  // Função para mapear dias de estudo aos pontos de dados do gráfico
  List<double> mapStudyDaysToChartData({
    required List<dynamic> diasEstudo,
    required List<String> chartLabels,
  }) {
    // Converte os timestamps para strings no formato "Dia Mês"
    List<String> formattedStudyDays = diasEstudo.map((data) {
      DateTime date = DateTime.fromMillisecondsSinceEpoch(
        data['timeStamp'].seconds * 1000 +
            (data['timeStamp'].nanoseconds ~/ 1000000),
      );
      return formatDate(date);
    }).toList();

    // Mapeia cada dia dos últimos 7 dias para 1 ou 0
    return chartLabels.map((label) {
      return formattedStudyDays.contains(label) ? 0.1 : 0.0;
    }).toList();
  }

  // Formata a data como "Dia Mês" (ex: "5 nov.")
  String formatDate(DateTime date) {
    return "${date.day} ${_monthAbbreviation(date.month)}";
  }

  // Função auxiliar para obter a abreviação do mês
  String _monthAbbreviation(int month) {
    const months = [
      "jan.",
      "fev.",
      "mar.",
      "abr.",
      "mai.",
      "jun.",
      "jul.",
      "ago.",
      "set.",
      "out.",
      "nov.",
      "dez."
    ];
    return months[month - 1];
  }
}

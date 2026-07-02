class KpiModel {
  final String title;
  final String value;
  final double percentageChange;
  final bool isPositive;
  final String subtitle;

  KpiModel({
    required this.title,
    required this.value,
    required this.percentageChange,
    required this.isPositive,
    required this.subtitle,
  });
}

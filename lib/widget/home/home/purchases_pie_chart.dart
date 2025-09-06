import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:my_college/core/colors/app_colors.dart';

class PurchasesPieChart extends StatelessWidget {
  final String studentsCount;
  final String form1;
  final String form2;
  final String interviews;
  PurchasesPieChart({
    super.key,
    required this.studentsCount,
    required this.form1,
    required this.form2,
    required this.interviews,
  });
  // البيانات الثابتة (يمكنك تعديلها يدوياً)
  final int foodCount = 15;
  final int drinkCount = 10;
  final int accessoriesCount = 5;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  buildLegend(
                    color: AppColors.blue,
                    label: 'استمارة 1',
                    value: form1,
                    backgroundColor: isDark
                        ? AppColors.primaryDarkGrey
                        : AppColors.lightWitheGrey,
                    textColor: isDark
                        ? AppColors.textDarkTheme
                        : AppColors.textLightBlack,
                    valueColor: AppColors.textHomeGrey,
                  ),
                  const SizedBox(height: 10),
                  buildLegend(
                    color: AppColors.yellow,
                    label: 'استمارة 2',
                    value: form2,
                    backgroundColor: isDark
                        ? AppColors.primaryDarkGrey
                        : AppColors.lightWitheGrey,
                    textColor: isDark
                        ? AppColors.textDarkTheme
                        : AppColors.textLightBlack,
                    valueColor: AppColors.textHomeGrey,
                  ),
                  const SizedBox(height: 10),
                  buildLegend(
                    color: AppColors.red,
                    label: 'مقابلة نهائية',
                    value: interviews,
                    backgroundColor: isDark
                        ? AppColors.primaryDarkGrey
                        : AppColors.lightWitheGrey,
                    textColor: isDark
                        ? AppColors.textDarkTheme
                        : AppColors.textLightBlack,
                    valueColor: AppColors.textHomeGrey,
                  ),
                ],
              ),
            ),
            // ----- Pie Chart
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 160,
                  height: 120,
                  child: PieChart(
                    PieChartData(
                      sectionsSpace: 0,
                      centerSpaceRadius: 40,
                      startDegreeOffset: -130,
                      sections: [
                        PieChartSectionData(
                          value: foodCount.toDouble(),
                          color: AppColors.blue,
                          radius: 25,
                          title: '',
                        ),
                        PieChartSectionData(
                          value: drinkCount.toDouble(),
                          color: AppColors.yellow,
                          radius: 25,
                          title: '',
                        ),
                        PieChartSectionData(
                          value: accessoriesCount.toDouble(),
                          color: AppColors.red,
                          radius: 25,
                          title: '',
                        ),
                      ],
                    ),
                  ),
                ),
                // ----- Details Legend
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      studentsCount.replaceAll(RegExp(r'[^0-9]'), ''),
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: isDark
                            ? AppColors.textDarkTheme
                            : AppColors.textLightBlack,
                      ),
                    ),
                    //const SizedBox(height: 2),
                    Text(
                      studentsCount.replaceAll(RegExp(r'[^\u0600-\u06FF]'), ''),
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: isDark
                            ? AppColors.textDarkTheme
                            : AppColors.textLightBlack,
                      ),
                    ),
                  ],
                ),
              ],
            )
          ],
        ),
      ],
    );
  }

  // ودجت مساعد لبناء الأسطر الجانبية لكل فئة
  Widget buildLegend(
      {required Color color,
      required Color textColor,
      required Color valueColor,
      required String label,
      required String value,
      required Color backgroundColor}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // const SizedBox(width: 8),

        Padding(
          padding: const EdgeInsets.only(left: 12),
          child: SizedBox(
            width: 50,
            child: Text(
              value,
              style: TextStyle(fontSize: 13, color: valueColor),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 16, right: 16),
          child: SizedBox(
            width: 55,
            child: Text(
              textAlign: TextAlign.right,
              '$label ',
              style: TextStyle(
                  fontSize: 13, fontWeight: FontWeight.bold, color: textColor),
            ),
          ),
        ),
        // SizedBox(
        //   width: 23,
        // ),
        Padding(
          padding: const EdgeInsets.only(bottom: 4, top: 4),
          child: Column(
            children: [
              Container(
                width: 13,
                height: 13,
                decoration: BoxDecoration(
                  color: backgroundColor,
                  shape: BoxShape.circle,
                  border: Border.all(width: 2.5, color: color),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

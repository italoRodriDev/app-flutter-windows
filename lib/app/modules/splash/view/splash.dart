import 'package:flutter/material.dart';
import 'package:flutter_crise/components/text.component.dart';
import 'package:get/get.dart';
import 'package:painel_windows_flutter/app/config/colors/colors.dart';
import 'package:painel_windows_flutter/app/modules/splash/view/components/charts/donut_chart.dart';
import 'package:painel_windows_flutter/app/modules/splash/view/components/charts/radial_bar_chart.dart';
import 'package:painel_windows_flutter/app/modules/splash/view/components/side_bar.dart';

import '../controller/splash.controller.dart';
import 'components/charts/lines_chart.dart';

class SplashScreen extends GetView<SplashController> {
  double sizeSideBar = 0;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              left: 0,
              top: 0,
              bottom: 0,
              child: Container(
                height: size.height,
                width: sizeSideBar,
                color: AppColor.primary,
                child: SideBarComponent(),
              ),
            ),
            Positioned(
              right: 0,
              top: 0,
              bottom: 0,
              child: AnimatedContainer(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(26),
                    bottomLeft: Radius.circular(26),
                  ),
                  color: AppColor.light,
                ),
                curve: Curves.easeIn,
                duration: Duration(seconds: 3),
                width: size.width - 80,
                height: size.height,
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsetsGeometry.only(left: 30),
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsetsGeometry.all(10),
                          child: Row(
                            children: [
                              SearchBar(
                                elevation: WidgetStatePropertyAll(1),
                                hintText: 'Buscar dados...',
                                leading: Icon(
                                  Icons.search,
                                  color: AppColor.medium,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsGeometry.all(10),
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: AppColor.medium),
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: Column(
                              children: [
                                TextComponent(
                                  value: 'Vendas nos últimos meses',
                                  fontWeight: FontWeight.w800,
                                  fontSize: 18,
                                  color: AppColor.secondary,
                                ),
                                LineChartComponent(
                                  colors: [
                                    AppColor.primary,
                                    AppColor.secondary,
                                  ],
                                  labels: [
                                    'Janeiro',
                                    'Fevereiro',
                                    'Março',
                                    'Abril',
                                    'Maio',
                                    'Junho',
                                    'Julho',
                                    'Agosto',
                                    'Setembro',
                                    'Outubro',
                                    'Novembro',
                                    'Dezembro',
                                  ],
                                  values: [
                                    233,
                                    22,
                                    2,
                                    33,
                                    123,
                                    455,
                                    310,
                                    120,
                                    540,
                                    87,
                                    230,
                                    400,
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsGeometry.all(10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: 400,
                                decoration: BoxDecoration(
                                  border: Border.all(color: AppColor.medium),
                                  borderRadius: BorderRadius.circular(24),
                                ),
                                child: Column(
                                  children: [
                                    TextComponent(
                                      value: 'Objetivos concluídos',
                                      fontWeight: FontWeight.w800,
                                      fontSize: 18,
                                      color: AppColor.secondary,
                                    ),
                                    RadialBarChartComponent(
                                      colors: [
                                        AppColor.primary,
                                        Colors.pink,
                                        Colors.orange,
                                        Colors.redAccent,
                                        Colors.lightGreenAccent,
                                      ],
                                      labels: [
                                        'Italo',
                                        'Marcos',
                                        'Bruna',
                                        'Charles',
                                        'Deborah',
                                      ],
                                      values: [30, 80, 22, 30, 100],
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                height: 400,
                                decoration: BoxDecoration(
                                  border: Border.all(color: AppColor.medium),
                                  borderRadius: BorderRadius.circular(24),
                                ),
                                child: Column(
                                  children: [
                                    TextComponent(
                                      value: 'Setores produtivos',
                                      fontWeight: FontWeight.w800,
                                      fontSize: 18,
                                      color: AppColor.secondary,
                                    ),
                                    RadialBarChartComponent(
                                      colors: [
                                        AppColor.primary,
                                        Colors.green,
                                        Colors.purple,
                                        Colors.redAccent,
                                        Colors.lightGreenAccent,
                                      ],
                                      labels: [
                                        'Italo',
                                        'Marcos',
                                        'Bruna',
                                        'Charles',
                                        'Deborah',
                                      ],
                                      values: [30, 80, 22, 30, 100],
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                height: 400,
                                decoration: BoxDecoration(
                                  border: Border.all(color: AppColor.medium),
                                  borderRadius: BorderRadius.circular(24),
                                ),
                                child: Column(
                                  children: [
                                    TextComponent(
                                      value: 'Projetos em andamento',
                                      fontWeight: FontWeight.w800,
                                      fontSize: 18,
                                      color: AppColor.secondary,
                                    ),
                                    RadialBarChartComponent(
                                      colors: [
                                        AppColor.primary,
                                        Colors.pink,
                                        Colors.orange,
                                        Colors.blue,
                                        Colors.purpleAccent,
                                      ],
                                      labels: [
                                        'Italo',
                                        'Marcos',
                                        'Bruna',
                                        'Charles',
                                        'Deborah',
                                      ],
                                      values: [30, 80, 22, 30, 100],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

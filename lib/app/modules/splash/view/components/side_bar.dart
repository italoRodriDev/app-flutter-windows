import 'package:flutter/material.dart';
import '../../../../config/colors/colors.dart';

class SideBarComponent extends StatefulWidget {
  List<String> items = [];
  SideBarComponent({super.key});

  @override
  State<SideBarComponent> createState() => _SideBarComponentState();
}

class _SideBarComponentState extends State<SideBarComponent> {
  int currentPage = 0;
  int hoveredIndex = -1; // Índice do item que está com mouse em cima

  @override
  Widget build(BuildContext context) {
    List<IconData> icons = [
      Icons.dashboard,
      Icons.account_circle,
      Icons.chat,
      Icons.settings,
    ];

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(icons.length, (index) {
        return Padding(
          padding: const EdgeInsets.only(left: 10, bottom: 10, top: 10),
          child: MouseRegion(
            onEnter: (_) => setState(() => hoveredIndex = index),
            onExit: (_) => setState(() => hoveredIndex = -1),
            child: Transform.rotate(
              angle: hoveredIndex == index ? 0.5 : 0, // gira 0.5 rad (≈28°)
              child: AnimatedContainer(
                curve: Curves.easeInOut,
                duration: Duration(milliseconds: 600),
                width: hoveredIndex == index || currentPage == index ? 60 : 40,
                height: hoveredIndex == index || currentPage == index ? 60 : 40,
                decoration: BoxDecoration(
                  color: hoveredIndex == index || currentPage == index
                      ? Colors.white
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Transform.rotate(
                  angle: hoveredIndex == index ? -0.5 : 0,
                  child: IconButton(
                    onPressed: () {
                      currentPage = index;
                      setState(() {});
                    },
                    icon: Icon(
                      icons[index],
                      size: 40,
                      color: hoveredIndex == index || currentPage == index
                          ? AppColor.primary
                          : Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}

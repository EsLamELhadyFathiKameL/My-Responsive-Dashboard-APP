import 'package:flutter/material.dart';
import 'package:my_responsive_dash_board_app/UtiLs/my_custom_app_text_styles.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_card_page_view.dart';
import 'package:my_responsive_dash_board_app/Views/Widgets/My_Responsive_Layout_Widgets/my_dot_indicators_list.dart';

class MyCustomCardSection extends StatefulWidget {
  const MyCustomCardSection({super.key});

  @override
  State<MyCustomCardSection> createState() => _MyCustomCardSectionState();
}

class _MyCustomCardSectionState extends State<MyCustomCardSection> {
  late PageController pageControLLer;
  int currentPageIndex = 0;
  @override
  void initState() {
    super.initState();
    pageControLLer = PageController();
    pageControLLer.addListener(() {
      setState(() {
        currentPageIndex = pageControLLer.page!.round();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("My card", style: MyCustomAPPTextStyLes.styLeSemiBoLd20(context)),
        const SizedBox(height: 10),
        MyCustomCardPageView(pageControLLer: pageControLLer),
        const SizedBox(height: 10),
        MyCustomDotIndicatorsList(currentPageIndex: currentPageIndex),
      ],
    );
  }
}

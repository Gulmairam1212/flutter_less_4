import 'package:flutter_less_4/router/app_router.gr.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_less_4/data/models/on_board_model.dart';
import 'package:flutter_less_4/ui/widgets/base_button.dart';
import 'package:flutter_less_4/ui/widgets/on_board/widget/on_board_widget.dart';

@RoutePage()
class OnBoardPage extends StatefulWidget {
  const OnBoardPage({super.key});

  @override
  State<OnBoardPage> createState() => _OnBoardPageState();
}

class _OnBoardPageState extends State<OnBoardPage> {
  final PageController _pageController = PageController();
  List<OnBoardModel> listOnBoard = [
    OnBoardModel(
      title: 'Все задачи\nв одном месте',
      desc: 'Записывайте дела, покупки и планы - больше ничего не забудьте',
      icon: 'images/assets/clipboard.svg.svg',
    ),
    OnBoardModel(
      title: 'Отмечайте выполненное',
      desc:
          'Нажмите на задачу, чтобы открыть подробности, или удалите ее, когда она больше не нужна',
      icon: 'images/assets/clipboard.svg.svg',
    ),
    OnBoardModel(
      title: 'Начните планировать',
      desc:
          'Добавьте первую задачу кнопкой + и следите, как растет ваш прогресс',
      icon: 'images/assets/clipboard.svg.svg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffff6f4ff),
      body: SafeArea(
        child: PageView.builder(
          controller: _pageController,
          itemCount: listOnBoard.length,
          itemBuilder: (context, index) {
            bool isVisible = listOnBoard.length == index + 1;
            return OnBoardWidget(
              isFinish: isVisible,
              isVisibleSkip: !isVisible,
              onStart: () {
                if (isVisible) {
                  context.replaceRoute(MainRoute());
                } else {
                  _pageController.animateToPage(
                    index + 1,
                    duration: Duration(milliseconds: 500),
                    curve: Curves.easeIn,
                  );
                }
              },

              onSkip: () {
                if (!isVisible) {
                  _pageController.animateToPage(
                    listOnBoard.length,
                    duration: Duration(milliseconds: 500),
                    curve: Curves.easeIn,
                  );
                }
              },

              onBoard: listOnBoard[index],
            );
          },
        ),
      ),
    );
  }
}

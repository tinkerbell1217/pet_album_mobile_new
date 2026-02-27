import 'package:flutter/material.dart';
import 'package:petAblumMobile/core/theme/app_colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:petAblumMobile/core/theme/app_fonts_style_suit.dart';
import 'package:petAblumMobile/core/widgets/common_app_bar_main_scaffold.dart';
import 'package:petAblumMobile/features/presentation/pages/album_crud/album_icon_button_list_box.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:petAblumMobile/features/presentation/pages/album_crud/edit/background_template_sheet.dart';
import 'package:petAblumMobile/features/presentation/pages/album_crud/edit/drawing_tool_sheet.dart';


class AlbumEditFormPage extends StatefulWidget {
  const AlbumEditFormPage({super.key});

  @override
  State<AlbumEditFormPage> createState() => _AlbumEditFormPageState();
}

class _AlbumEditFormPageState extends State<AlbumEditFormPage> {
  bool _isInitialState = true;
  bool _showBackgroundPanel = false;
  bool _showDrawingPanel = false;
  bool _showModalSheet = false; // photo/sticker/text 모달 시트 열림 여부

  List<DrawingPoint?> drawingPoints = [];
  String currentLineStyle = '실선';
  double currentLineWidth = 4;
  Color currentColor = const Color(0xFFBDBDBD);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CommonMainAppBar(
        // 1. undo/redo: 맨 왼쪽에서 20px, 아이콘 간격 8px
        leadingPadding: const EdgeInsets.only(left: 20),
        leadingContent: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              onTap: () {},
              child: SvgPicture.asset(
                'assets/system/icons/icon_undo.svg',
                width: 24,
                height: 24,
                colorFilter: ColorFilter.mode(
                  AppColors.f05,
                  BlendMode.srcIn,
                ),
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () {},
              child: SvgPicture.asset(
                'assets/system/icons/icon_redo.svg',
                width: 24,
                height: 24,
                colorFilter: ColorFilter.mode(
                  AppColors.f05,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ],
        ),
        // 2. 앨범 이름 정중앙, subtitle20M120, f05
        title: '새로운 앨범',
        centerTitle: true,
        actions: [
          // 3. 취소/완료 오른쪽에서 20px
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                onTap: () {},
                child: Text(
                  '취소',
                  style: AppTextStyle.body16R120.copyWith(
                    color: AppColors.f03,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: () {},
                child: Text(
                  '완료',
                  style: AppTextStyle.body16R120.copyWith(
                    color: AppColors.f05,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      body: Stack(
        children: [
          /// 메인 컨텐츠
          Column(
            children: [
              if (_isInitialState)
                Expanded(
                  child: SafeArea(
                    child: _first(),
                  ),
                ),
            ],
          ),

          /// 배경 템플릿 패널
          AnimatedPositioned(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOut,
            left: 0,
            right: 0,
            bottom: _showBackgroundPanel ? 0 : -400,
            child: BackgroundTabletPanel(
              onClose: () {
                setState(() {
                  _showBackgroundPanel = false;
                });
              },
              onColorChanged: (color) {
                print('Selected color: $color');
              },
            ),
          ),

          /// 드로잉 툴 패널
          AnimatedPositioned(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOut,
            left: 0,
            right: 0,
            bottom: _showDrawingPanel ? 0 : -500,
            child: DrawingToolPanel(
              onSettingsChanged: (style, width, color) {
                setState(() {
                  currentLineStyle = style;
                  currentLineWidth = width;
                  currentColor = color;
                });
              },
              onClose: () {
                setState(() {
                  _showDrawingPanel = false;
                });
              },
            ),
          ),

          /// 하단 고정 아이콘바 — 어떤 패널이든 열리면 숨김
          if (!_showBackgroundPanel && !_showDrawingPanel && !_showModalSheet)
            Positioned(
              left: 0,
              right: 0,
              bottom: 24,
              child: Center(
                child: EditorIconBar(
                  onBackgroundPressed: () {
                    setState(() {
                      _showBackgroundPanel = !_showBackgroundPanel;
                      if (_showBackgroundPanel) _showDrawingPanel = false;
                    });
                  },
                  onDrawPressed: () {
                    setState(() {
                      _showDrawingPanel = !_showDrawingPanel;
                      if (_showDrawingPanel) _showBackgroundPanel = false;
                    });
                  },
                  onSheetOpened: () {
                    setState(() => _showModalSheet = true);
                  },
                  onSheetClosed: () {
                    setState(() => _showModalSheet = false);
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _first() {
    return SingleChildScrollView(
      child: Padding(
        // 4. 양쪽 20px
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          children: [
            const SizedBox(height: 12),
            LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                // 4. 비율: 350:457 ≈ 1:1.306
                final height = width * (457 / 350);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DottedBorder(
                      options: RoundedRectDottedBorderOptions(
                        dashPattern: const [6, 4],
                        strokeWidth: 1,
                        radius: const Radius.circular(16),
                        color: AppColors.gray03,
                        padding: EdgeInsets.zero,
                      ),
                      child: Container(
                        width: width,
                        height: height,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          '표지 영역입니다.\n앨범의 표지를 꾸며주세요!',
                          textAlign: TextAlign.center,
                          style: AppTextStyle.body16M140.copyWith(
                            color: AppColors.f02,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Center(
                      child: Text(
                        '아래로 스크롤해서 앨범을 꾸며주세요.',
                        style: AppTextStyle.body16M120.copyWith(
                          color: AppColors.f02,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}


class DrawingPoint {
  final Offset offset;
  final Paint paint;

  DrawingPoint({required this.offset, required this.paint});
}

// 커스텀 페인터
class DrawingPainter extends CustomPainter {
  final List<DrawingPoint?> drawingPoints;

  DrawingPainter({required this.drawingPoints});

  @override
  void paint(Canvas canvas, Size size) {
    for (int i = 0; i < drawingPoints.length - 1; i++) {
      if (drawingPoints[i] != null && drawingPoints[i + 1] != null) {
        canvas.drawLine(
          drawingPoints[i]!.offset,
          drawingPoints[i + 1]!.offset,
          drawingPoints[i]!.paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
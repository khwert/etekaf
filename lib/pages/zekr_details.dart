import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tasbih_etekaf/api/dhikr_service.dart';
import 'package:tasbih_etekaf/api/model/dhikr_details_model.dart';
import 'package:tasbih_etekaf/components/widget/my_button.dart';
import 'package:tasbih_etekaf/ui/my_colors.dart';
import 'package:tasbih_etekaf/ui/textstyle.dart';

class DhikrDetailsScreen extends StatefulWidget {
  final String dhikrTitle;
  final String textUrl;

  const DhikrDetailsScreen({
    super.key,
    required this.dhikrTitle,
    required this.textUrl,
  });

  @override
  State<DhikrDetailsScreen> createState() => _DhikrDetailsScreenState();
}

class _DhikrDetailsScreenState extends State<DhikrDetailsScreen> {
  final PageController _pageController = PageController();
  int currentIndex = 0;

  late Future<DhikrDetails> _detailsFuture;
  List<DhikrSection>? _sections;

  @override
  void initState() {
    super.initState();
    _detailsFuture = DhikrService().fetchDhikrDetails(widget.textUrl);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void nextPage() {
    if (currentIndex < (_sections?.length ?? 0) - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    }
  }

  void previousPage() {
    if (currentIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backColor(context),
      appBar: AppBar(
        backgroundColor: AppColors.backColor(context),
        title: Text(
          widget.dhikrTitle,
          style: titleStyle(20, AppColors.textColor(context)),
        ),
        centerTitle: true,
      ),
      body: FutureBuilder<DhikrDetails>(
        future: _detailsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                  AppColors.accentColor(context),
                ),
                strokeWidth: 3,
              ),
            );
          } else if (snapshot.hasError) {
            return buildErrorWidget(
              message:
                  'عذرًا، حدث خطأ أثناء تحميل الأذكار.\nتحقق من اتصالك بالإنترنت.',
              onRetry: () {
                setState(() {
                  _detailsFuture =
                      DhikrService().fetchDhikrDetails(widget.textUrl);
                });
              },
            );
          } else if (!snapshot.hasData || snapshot.data!.sections.isEmpty) {
            return buildErrorWidget(
              message: 'عذرًا، لا توجد أذكار متاحة لهذا القسم حاليًا.',
              onRetry: () {
                setState(() {
                  _detailsFuture =
                      DhikrService().fetchDhikrDetails(widget.textUrl);
                });
              },
            );
          }

          _sections ??= snapshot.data!.sections;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: PageView.builder(
                  itemCount: _sections!.length,
                  physics: const NeverScrollableScrollPhysics(),
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      currentIndex = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    final section = _sections![index];
                    return SingleChildScrollView(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        section.text,
                        style: quoteStyle(
                          22,
                          AppColors.textColor(context),
                          FontWeight.normal,
                          2.5,
                        ),
                        textAlign: TextAlign.right,
                      ),
                    );
                  },
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Divider(
                    height: 0,
                    color:
                        AppColors.accentColor(context).withValues(alpha: 0.5),
                  ),
                  RichText(
                    textDirection: TextDirection.ltr,
                    text: TextSpan(
                      text: _sections![currentIndex].currentCount.toString(),
                      style: numFont(30, AppColors.textColor(context), 3),
                      children: <TextSpan>[
                        TextSpan(
                          text: '/${_sections![currentIndex].requiredCount}',
                          style: numFont(15, AppColors.accentColor(context), 3),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      myButton(
                        () {
                          setState(() {
                            _sections![currentIndex].reset();
                          });
                        },
                        Icon(
                          Icons.restart_alt_outlined,
                          size: 35,
                          color: AppColors.cardColor(context),
                        ),
                        AppColors.accentColor(context),
                        size: 50,
                      ),
                      myButton(
                        () async {
                          final section = _sections![currentIndex];

                          if (section.currentCount < section.requiredCount) {
                            setState(() {
                              section.increment(); // ✅ يزيد العدد فعلاً الآن
                            });

                            if (section.currentCount == section.requiredCount) {
                              HapticFeedback.mediumImpact();
                              final overlay = Overlay.of(context);
                              final overlayEntry = OverlayEntry(
                                builder: (context) => Positioned(
                                  top: MediaQuery.of(context).size.height * 0.4,
                                  left: 50,
                                  right: 50,
                                  child: Material(
                                    color: Colors.transparent,
                                    child: Container(
                                      padding: const EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                        color: AppColors.cardColor(context),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text(
                                        'تم إكمال الذكر',
                                        textAlign: TextAlign.center,
                                        style: titleStyle(
                                          20,
                                          AppColors.textColor(context),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );

                              overlay.insert(overlayEntry);
                              Future.delayed(
                                const Duration(seconds: 1),
                                () => overlayEntry.remove(),
                              );
                            }
                          }
                        },
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.accentColor(context),
                            shape: BoxShape.circle,
                          ),
                        ),
                        AppColors.accentColor(context),
                        size: 80,
                      ),
                      myButton(
                        () {
                          setState(() {
                            _sections![currentIndex].decrement();
                          });
                        },
                        Icon(
                          Icons.backspace,
                          size: 28,
                          color: AppColors.cardColor(context),
                        ),
                        AppColors.accentColor(context),
                        size: 50,
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      myButton(
                        previousPage,
                        Icon(
                          Icons.arrow_back_rounded,
                          size: 35,
                          color: currentIndex == 0
                              ? AppColors.accentColor(context)
                                  .withValues(alpha: 0.5)
                              : AppColors.accentColor(context),
                        ),
                        currentIndex == 0
                            ? AppColors.textColor(context)
                                .withValues(alpha: 0.8)
                            : AppColors.textColor(context),
                        size: 40,
                      ),
                      RichText(
                        textDirection: TextDirection.ltr,
                        text: TextSpan(
                          text: "${_sections!.length}",
                          style: numFont(25, AppColors.accentColor(context), 3),
                          children: <TextSpan>[
                            TextSpan(
                              text: '/${currentIndex + 1}',
                              style:
                                  numFont(15, AppColors.textColor(context), 3),
                            ),
                          ],
                        ),
                      ),
                      myButton(
                        nextPage,
                        Icon(
                          Icons.arrow_forward_rounded,
                          size: 35,
                          color: currentIndex == _sections!.length - 1
                              ? AppColors.accentColor(context)
                                  .withValues(alpha: 0.5)
                              : AppColors.accentColor(context),
                        ),
                        currentIndex == _sections!.length - 1
                            ? AppColors.textColor(context)
                                .withValues(alpha: 0.8)
                            : AppColors.textColor(context),
                        size: 40,
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 10),
            ],
          );
        },
      ),
    );
  }

  Widget buildErrorWidget({
    required String message,
    required VoidCallback onRetry,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.cloud_off_rounded,
              size: 60,
              color: AppColors.accentColor(context).withValues(alpha: 0.7),
            ),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: quoteStyle(
                18,
                AppColors.textColor(context).withValues(alpha: 0.8),
                FontWeight.normal,
                1.5,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: Icon(
                Icons.refresh_rounded,
                size: 18,
                color: AppColors.textColor(context),
              ),
              label: Text(
                'إعادة المحاولة',
                textAlign: TextAlign.center,
                style: quoteStyle(
                  18,
                  AppColors.textColor(context).withValues(alpha: 0.8),
                  FontWeight.normal,
                  1.5,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accentColor(context),
                foregroundColor: AppColors.cardColor(context),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

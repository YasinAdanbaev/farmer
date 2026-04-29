import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:farmer/core/app_assets/app_icons.dart';
import 'package:farmer/core/extensions.dart';
import 'package:farmer/core/theme/app_colors.dart';

class FaqView extends StatefulWidget {
  const FaqView({super.key});

  @override
  State<FaqView> createState() => _FaqViewState();
}

class _FaqViewState extends State<FaqView> {
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, String>> faqs = [
    {
      'question': 'Как оформить страховку через ваше приложение?',
      'answer':
          'Мы стремимся отвечать в течение 15 минут в чате и 24 часов по email.',
    },
    {
      'question': 'Что такое клубная карта?',
      'answer':
          'Клубная карта — это ваш ключ к эксклюзивным скидкам и специальным предложениям от наших партнеров. Она позволяет экономить на отелях, ресторанах, экскурсиях и других туристических услугах.',
    },
    {
      'question': 'Какие функции есть в приложении?',
      'answer':
          'Мы стремимся отвечать в течение 15 минут в чате и 24 часов по email.',
    },
    {
      'question': 'Сколько времени занимает ответ от поддержки?',
      'answer':
          'Мы стремимся отвечать в течение 15 минут в чате и 24 часов по email.',
    },
    {
      'question': 'Как связаться с поддержкой?',
      'answer':
          'Мы стремимся отвечать в течение 15 минут в чате и 24 часов по email.',
    },
  ];

  List<Map<String, String>> filteredFaqs = [];
  Map<String, bool> expandedState = {};

  @override
  void initState() {
    super.initState();
    filteredFaqs = faqs;
    for (var faq in faqs) {
      expandedState[faq['question']!] = false;
    }
  }

  void _filterFaqs(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredFaqs = faqs;
      } else {
        filteredFaqs =
            faqs
                .where(
                  (faq) => faq['question']!.toLowerCase().contains(
                    query.toLowerCase(),
                  ),
                )
                .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        backgroundColor: AppColors.scaffoldBg,
        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              context.router.maybePop();
            },
            icon: SvgPicture.asset(AppIcons.backIcon),
          ),
          title: const Text('ЧАВО (FAQ)'),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextFormField(
                controller: _searchController,
                onChanged: _filterFaqs,
                style: context.textTh.displaySmall?.copyWith(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
                decoration: InputDecoration(
                  hintText: 'Поиск',
                  prefixIconConstraints: BoxConstraints(),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 13.h,
                  ),
                  prefixIcon: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      15.horizontalSpace,
                      SvgPicture.asset(
                        AppIcons.search,
                        width: 18.w,
                        height: 18.w,
                      ),
                      5.horizontalSpace,
                    ],
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
            ),
            Expanded(
              child: ListView.separated(
                itemCount: filteredFaqs.length,
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                itemBuilder: (context, index) {
                  var faq = filteredFaqs[index];
                  bool isExpanded = expandedState[faq['question']!] ?? false;
                  return Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15.r),
                      color: Colors.white,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ListTile(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15.r),
                          ),
                          title: Text(
                            faq['question']!,
                            style: context.textTh.displaySmall?.copyWith(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          tileColor: Colors.white,
                          trailing:
                              faq['answer']!.isNotEmpty
                                  ? Icon(
                                    isExpanded
                                        ? Icons.keyboard_arrow_up
                                        : Icons.keyboard_arrow_down,
                                  )
                                  : const Icon(
                                    Icons.arrow_forward_ios,
                                    size: 16,
                                  ),
                          onTap: () {
                            if (faq['answer']!.isNotEmpty) {
                              setState(() {
                                expandedState[faq['question']!] = !isExpanded;
                              });
                            }
                          },
                        ),
                        if (isExpanded && faq['answer']!.isNotEmpty)
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 14.w),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Divider(
                                  height: 2,
                                  thickness: 1.5,
                                  color: AppColors.grayBackground,
                                ),
                                10.verticalSpace,
                                Text(
                                  faq['answer']!,
                                  style: context.textTh.displaySmall?.copyWith(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                15.verticalSpace,
                              ],
                            ),
                          ),
                      ],
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return 10.verticalSpace;
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

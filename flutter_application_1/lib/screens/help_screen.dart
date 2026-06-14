import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_1/data/faq_item_data.dart';
import 'package:flutter_application_1/data/profile_menu_item_data.dart';
import 'package:flutter_application_1/theme/app_colors.dart';
import 'package:flutter_application_1/widgets/primary.dart';
import 'package:flutter_application_1/widgets/search_field.dart';
import 'package:flutter_application_1/widgets/secondary.dart';

import '../widgets/profile_menu_model.dart';

class HelpScreen extends StatefulWidget {
  const HelpScreen({super.key});

  @override
  State<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> {
  bool _isFAQ = true;
  // ignore: prefer_final_fields
  Set<int> _expandedIndex = {0};

  @override
  Widget build(BuildContext context) {
    final itemsFaq = faqList;
    final itemsProfileMenu = buildHelpCenter(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: AppColors.mainBlueColor,
        statusBarIconBrightness: Brightness.light,
      ),

      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.mainBlueColor,
          elevation: 0,
          automaticallyImplyLeading: false,
          // toolbarHeight: kToolbarHeight + customHeight,
          leading: Padding(
            padding: const EdgeInsets.only(left: 20),
            child: IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
            ),
          ),
          title: Text(
            'Help center',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          centerTitle: true,
        ),
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  Container(
                    color: AppColors.mainBlueColor,
                    child: Padding(
                      padding: const EdgeInsets.only(
                        right: 30,
                        bottom: 20,
                        left: 30,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Text(
                            'How can we help you?',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: AppColors.background,
                            ),
                          ),
                          const SizedBox(height: 20),
                          SearchField(),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),

                  if (_isFAQ) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        PrimaryButton(
                          text: 'FAQ',
                          onPressed: () {},
                          fontSize: 20,
                          width: 143,
                          height: 40,
                        ),
                        const SizedBox(width: 11),
                        SecondaryButton(
                          text: 'Contact us',
                          onPressed: () => setState(() => _isFAQ = false),
                          fontSize: 20,
                          width: 143,
                          height: 40,
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      spacing: 8,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        PrimaryButton(
                          text: 'Popular Topic',
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          onPressed: () {},
                          width: 94,
                          height: 26,
                          fontSize: 14,
                        ),
                        SecondaryButton(
                          text: 'General',
                          onPressed: () {},
                          width: 94,
                          height: 26,
                          fontSize: 14,
                        ),
                        SecondaryButton(
                          text: 'Services',
                          onPressed: () {},
                          width: 95,
                          height: 26,
                          fontSize: 14,
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),
                  ] else ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SecondaryButton(
                          text: 'FAQ',
                          fontSize: 20,
                          onPressed: () => setState(() => _isFAQ = true),
                          width: 143,
                          height: 40,
                        ),
                        const SizedBox(width: 10),
                        PrimaryButton(
                          text: 'Contact us',
                          fontSize: 20,
                          onPressed: () {},
                          width: 143,
                          height: 40,
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),

            if (_isFAQ)
              SliverList.separated(
                itemCount: itemsFaq.length,
                itemBuilder: (context, index) {
                  final item = itemsFaq[index];
                  return _buildScreenFaq(item.question, item.answer, index);
                },
                separatorBuilder: (_, __) => const SizedBox(height: 14),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.symmetric(
                  vertical: 35,
                  horizontal: 30,
                ),
                sliver: SliverList.separated(
                  itemCount: itemsProfileMenu.length,
                  itemBuilder: (context, index) {
                    return ProfileMenuTile(item: itemsProfileMenu[index]);
                  },
                  separatorBuilder: (_, __) => const SizedBox(height: 16),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildScreenFaq(
    String titleSpecialization,
    String titleAnswer,
    int index,
  ) {
    final isExpanded = _expandedIndex.contains(index);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => setState(() {
              if (isExpanded) {
                _expandedIndex.remove(index);
              } else {
                _expandedIndex.add(index);
              }
            }),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: AppColors.bgTextField,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    titleSpecialization,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w200),
                  ),
                  Icon(
                    _expandedIndex.contains(index)
                        ? Icons.expand_less
                        : Icons.expand_more,
                    color: AppColors.mainBlueColor,
                  ),
                ],
              ),
            ),
          ),

          AnimatedCrossFade(
            firstChild: Container(),
            secondChild: Padding(
              padding: const EdgeInsetsGeometry.only(
                top: 10,
                left: 20,
                right: 20,
              ),
              child: Text(
                titleAnswer,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w200,
                  height: 1.0,
                ),
              ),
            ),
            crossFadeState: _expandedIndex.contains(index)
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: Duration(milliseconds: 200),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:noor_quran/features/quran/domain/entities/surah.dart';
import 'package:to_arabic_number/to_arabic_number.dart';

class SurahCard extends StatelessWidget {
  final Surah surah;
  final VoidCallback onTap;

  const SurahCard({super.key, required this.surah, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).primaryColor;

    return Directionality(
      textDirection: TextDirection.rtl, // ⭐ أهم سطر

      child: Card(
        margin: const EdgeInsets.only(bottom: 12),
        color: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),

        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),

          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),

            child: Row(
              textDirection: TextDirection.rtl,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // 🔵 رقم السورة (يمين فعليًا)
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      Arabic.number(surah.id.toString()),
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 14),

                // 📖 النص (في اليمين)
                Expanded(
                  child: Column(
                    textDirection: TextDirection.rtl,
                    crossAxisAlignment: CrossAxisAlignment.start,

                    // ⚠️ مهم: start هنا = يمين بسبب RTL
                    children: [
                      // ⭐ اسم السورة (هيفضل في اليمين)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            surah.nameArabic,
                            textDirection: TextDirection.rtl,
                            textAlign: TextAlign.right,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Amiri',
                              color: Theme.of(context).primaryColor,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              '${surah.englishName} ',
                              textAlign: TextAlign.left,
                              textDirection: TextDirection.ltr,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 13,

                                color: Colors.grey[600],
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 4),

                      // التفاصيل
                      Text(
                        'آياتها ${Arabic.number(surah.totalAyahs.toString())} • ${surah.revelationType == 'Meccan' ? 'مكية' : 'مدنية'}',
                        textDirection: TextDirection.rtl,
                        textAlign: TextAlign.right,
                        style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),

                //const SizedBox(width: 10),

                // ⬅️ السهم (يسار طبيعي في RTL)
                Icon(
                  Icons.chevron_right_rounded,
                  textDirection: TextDirection.rtl,
                  color: Theme.of(context).primaryColor,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

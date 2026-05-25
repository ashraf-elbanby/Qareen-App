# دليل تخصيص صفحة Home 🎨

## كيفية تعديل الصفحة حسب احتياجاتك

### 1️⃣ تغيير الآيات اليومية

الآيات موجودة في قائمة `dailyAyahs` بالسطر 14-25:

```dart
final List<Map<String, String>> dailyAyahs = [
  {
    'text': 'النص القرآني بالعربية',
    'translation': 'English translation',
    'surah': 'سورة الفاتحة - الجزء الأول - آية 1',
  },
  // أضف المزيد من الآيات هنا
];
```

### 2️⃣ تغيير معلومات الصلاة

بطاقة الصلاة موجودة في دالة `_buildPrayerTimeCard()` (السطر 104):

```dart
Text('الظهر',),  // اسم الصلاة
Text('11:45',),  // الوقت الحالي
Text('العصر',),  // الصلاة التالية
Text('2:50',),   // وقت الصلاة التالية
```

### 3️⃣ تغيير الميزات

الميزات موجودة في دالة `_buildFeaturesGrid()` (السطر 327-359):

```dart
final features = [
  {
    'icon': Icons.star,           // الأيقونة
    'label': 'أسماء الله الحسنى', // الاسم
    'route': '/quran',            // المسار
  },
  // أضف ميزات جديدة هنا
];
```

### 4️⃣ تغيير الألوان

جميع الألوان معرفة في أعلى دالة `build()` (السطر 29-32):

```dart
final isDark = Theme.of(context).brightness == Brightness.dark;
final bgColor = isDark ? const Color(0xff1a1a1a) : const Color(0xfff8f3e8);
final cardColor = isDark ? const Color(0xff2a2a2a) : Colors.white;
final textColor = isDark ? Colors.white : const Color(0xff5a4a42);
```

**أو غيّر الألوان مباشرة:**

```dart
const Color(0xff6d5d55)   // البني الفاتح
const Color(0xff5a4a42)   // البني الغامق
const Color(0xfff8f3e8)   // الكريمي الفاتح
const Color(0xff2a2a2a)   // الرمادي الغامق
```

### 5️⃣ إضافة صور حقيقية

الصورة الحالية في بطاقة الصلاة:

```dart
ClipRRect(
  borderRadius: BorderRadius.circular(12),
  child: Container(
    width: 120,
    height: 120,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      color: const Color(0xffe8dcc8),
    ),
    child: const Icon(
      Icons.menu_book,
      size: 60,
      color: Color(0xffb8860b),
    ),
  ),
),
```

بدّلها برصورة حقيقية:

```dart
ClipRRect(
  borderRadius: BorderRadius.circular(12),
  child: Image.asset(
    'assets/images/your_image.png',
    width: 120,
    height: 120,
    fit: BoxFit.cover,
  ),
),
```

### 6️⃣ إضافة بيانات ديناميكية

بدلاً من النصوص الثابتة، استخدم Cubit/Provider:

```dart
// مثال مع BlocBuilder
BlocBuilder<PrayerTimeCubit, PrayerTimeState>(
  builder: (context, state) {
    return _buildPrayerTimeCard(
      currentPrayer: state.currentPrayer,
      nextPrayer: state.nextPrayer,
    );
  },
);
```

### 7️⃣ تغيير أزرار الفلترة

الأزرار موجودة في `_buildFilterButtons()` (السطر 294-325):

```dart
_buildFilterButton('جميع التصنيفات', textColor),
_buildFilterButton('كل الوسائط', textColor),
_buildFilterButton('أوقات الصلاة', textColor),
```

### 8️⃣ إضافة وظائف الفلترة

أضف callbacks للأزرار:

```dart
Widget _buildFilterButton(
  String label,
  Color textColor,
  VoidCallback onPressed,
) {
  return GestureDetector(
    onTap: onPressed,
    child: Container(
      // ... الباقي
    ),
  );
}
```

### 9️⃣ تخصيص الـ Carousel

عدد الآيات، الارتفاع، وتأثيرات الانتقال:

```dart
SizedBox(
  height: 220,  // غيّر الارتفاع
  child: PageView.builder(
    onPageChanged: (index) {
      setState(() => _currentAyahIndex = index);
    },
    // أضف خيارات إضافية
    scrollDirection: Axis.horizontal,
    physics: const BouncingScrollPhysics(),
  ),
);
```

### 🔟 الحجم والمسافات

غيّر المسافات والحجم:

```dart
EdgeInsets.symmetric(horizontal: 16, vertical: 12)  // المسافات
BorderRadius.circular(16)                           // انحناء الزوايا
SizedBox(width: 120, height: 120)                   // أحجام
```

---

## 💡 نصائح مهمة

✅ **استخدم `StatefulWidget`** إذا كنت تريد حفظ حالة (مثل الكاروسيل الحالي)

✅ **استخدم `const`** قدر الإمكان لتحسين الأداء

✅ **استخدم `textDirection: TextDirection.rtl`** للنصوص العربية

✅ **اختبر في Dark Mode** باستخدام `isDark` المتغير

✅ **استخدم `context.go()`** للتنقل بدلاً من `Navigator.push()`

---

**استمتع بتطويرك! 🚀**

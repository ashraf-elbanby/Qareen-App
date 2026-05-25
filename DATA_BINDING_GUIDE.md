# كيفية ربط البيانات الحقيقية بصفحة Home

## 🔌 الربط مع Cubit/BLoC

### مثال 1: ربط أوقات الصلاة الحقيقية

```dart
// إنشاء Cubit للصلاة
class PrayerTimeCubit extends Cubit<PrayerTimeState> {
  PrayerTimeCubit() : super(PrayerTimeInitial());

  Future<void> fetchPrayerTimes() async {
    // احصل على أوقات الصلاة من API أو local storage
  }
}

// في الـ HomePageScreen
BlocBuilder<PrayerTimeCubit, PrayerTimeState>(
  builder: (context, state) {
    if (state is PrayerTimeLoaded) {
      return _buildPrayerTimeCard(
        currentPrayer: state.currentPrayer,
        currentTime: state.currentTime,
        nextPrayer: state.nextPrayer,
        nextTime: state.nextTime,
      );
    }
    return const SizedBox.shrink();
  },
);
```

### مثال 2: ربط الآيات اليومية

```dart
class AyahCubit extends Cubit<AyahState> {
  AyahCubit() : super(AyahInitial());

  Future<void> fetchDailyAyahs() async {
    // احصل على الآيات اليومية
    final ayahs = await ayahRepository.getDailyAyahs();
    emit(AyahLoaded(ayahs));
  }
}

// في الـ build method
BlocBuilder<AyahCubit, AyahState>(
  builder: (context, state) {
    if (state is AyahLoaded) {
      return SizedBox(
        height: 220,
        child: PageView.builder(
          itemCount: state.ayahs.length,
          itemBuilder: (context, index) {
            return _buildAyahCard(state.ayahs[index], isDark);
          },
        ),
      );
    }
    return const SizedBox.shrink();
  },
);
```

### مثال 3: ربط الميزات من قاعدة البيانات

```dart
class FeaturesCubit extends Cubit<FeaturesState> {
  FeaturesCubit() : super(FeaturesInitial());

  Future<void> fetchFeatures() async {
    final features = await featuresRepository.getFeatures();
    emit(FeaturesLoaded(features));
  }
}

// في الـ build method
BlocBuilder<FeaturesCubit, FeaturesState>(
  builder: (context, state) {
    if (state is FeaturesLoaded) {
      return GridView.builder(
        itemCount: state.features.length,
        itemBuilder: (context, index) {
          final feature = state.features[index];
          return _buildFeatureCard(
            context,
            IconData(feature.iconCodePoint),
            feature.label,
            feature.route,
            isDark,
            cardColor,
          );
        },
      );
    }
    return const SizedBox.shrink();
  },
);
```

## 🗄️ نموذج البيانات المقترح

```dart
// Models for Prayer Times
class PrayerTime {
  final String name;
  final String time;
  final String period; // صباح/مساء
  
  PrayerTime({
    required this.name,
    required this.time,
    required this.period,
  });
}

// Models for Ayah
class Ayah {
  final String text;
  final String translation;
  final String surah;
  
  Ayah({
    required this.text,
    required this.translation,
    required this.surah,
  });
}

// Models for Feature
class Feature {
  final String label;
  final int iconCodePoint;
  final String route;
  
  Feature({
    required this.label,
    required this.iconCodePoint,
    required this.route,
  });
}
```

## 📡 جلب البيانات من API

```dart
class PrayerTimeRepository {
  final dio = Dio();
  
  Future<List<PrayerTime>> getPrayerTimes(String city) async {
    try {
      final response = await dio.get(
        'https://api.example.com/prayer-times',
        queryParameters: {'city': city},
      );
      
      return List<PrayerTime>.from(
        response.data.map((x) => PrayerTime.fromJson(x)),
      );
    } catch (e) {
      print('Error: $e');
      return [];
    }
  }
}
```

## 💾 جلب البيانات من Local Storage (Hive)

```dart
class AyahLocalDataSource {
  final box = Hive.box<Ayah>('ayahs');
  
  Future<List<Ayah>> getDailyAyahs() async {
    // احصل على آيات اليوم من Hive
    return box.values.toList();
  }
  
  Future<void> saveDailyAyahs(List<Ayah> ayahs) async {
    // احفظ الآيات
    for (var ayah in ayahs) {
      await box.add(ayah);
    }
  }
}
```

## 🔄 دورة الحياة الكاملة

```dart
class HomePageScreen extends StatefulWidget {
  const HomePageScreen({super.key});

  @override
  State<HomePageScreen> createState() => _HomePageScreenState();
}

class _HomePageScreenState extends State<HomePageScreen> {
  @override
  void initState() {
    super.initState();
    
    // احصل على البيانات عند فتح الصفحة
    context.read<PrayerTimeCubit>().fetchPrayerTimes();
    context.read<AyahCubit>().fetchDailyAyahs();
    context.read<FeaturesCubit>().fetchFeatures();
  }

  @override
  Widget build(BuildContext context) {
    // ... الباقي
  }
}
```

## ⚡ Refresh والتحديث

```dart
// أضف زر لتحديث البيانات
FloatingActionButton(
  onPressed: () {
    context.read<PrayerTimeCubit>().fetchPrayerTimes();
    context.read<AyahCubit>().fetchDailyAyahs();
  },
  child: const Icon(Icons.refresh),
),

// أو استخدم RefreshIndicator
RefreshIndicator(
  onRefresh: () async {
    await context.read<PrayerTimeCubit>().fetchPrayerTimes();
    await context.read<AyahCubit>().fetchDailyAyahs();
  },
  child: SingleChildScrollView(
    // محتوى الصفحة
  ),
)
```

## 🎯 الخطوات التالية:

1. ✅ أنشئ Cubits للبيانات
2. ✅ أنشئ Repositories للوصول للبيانات
3. ✅ ربط Cubits مع الـ main.dart
4. ✅ استبدل النصوص الثابتة بـ BlocBuilder
5. ✅ اختبر الربط مع البيانات الحقيقية

---

استمتع بربط البيانات الحقيقية! 🎉

import 'models/news_item.dart';

// PLACEHOLDER: Naciba tbedal el function
// naciba 5alli same name w return type.
Future<List<NewsItem>> getNews() async {
  await Future.delayed(const Duration(milliseconds: 300));
  return const [
  
    NewsItem(
     id: 1,
     title: 'Sample: Stay hydrated during heat waves',
     titleAr: 'مثال: حافظ على ترطيب جسمك أثناء موجات الحر',
     summary: 'Sample item. Drink water regularly and avoid direct sun.',
     summaryAr: 'مثال. اشرب الماء بانتظام وتجنب أشعة الشمس المباشرة.',
     source: 'Sample source',
     publishedAt: '2026-12-10',
),
 NewsItem(
  id: 2,
  title: 'Sample: First aid course this weekend',
  titleAr: 'مثال: دورة في الإسعافات الأولية نهاية هذا الأسبوع',
  summary: 'Sample item. Learn CPR and basic wound care.',
  summaryAr: 'مثال. تعلّم الإنعاش القلبي الرئوي وكيفية العناية الأساسية بالجروح.',
  source: 'Sample source',
  publishedAt: '2026-12-08',
),
NewsItem(
  id: 3,
  title: 'Sample: Check your emergency contacts',
  titleAr: 'مثال: تحقق من جهات الاتصال الخاصة بالطوارئ',
  summary: 'Sample item. Keep your contact list up to date.',
  summaryAr: 'مثال. احرص على تحديث قائمة جهات الاتصال الخاصة بك.',
  source: 'Sample source',
  publishedAt: '2026-12-05',
),
  ];
}
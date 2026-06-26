import 'package:flutter_test/flutter_test.dart';
import 'package:al_ahsa_decor_contracting/main.dart';

void main() {
  testWidgets('فحص تشغيل التطبيق وواجهة الدخول', (WidgetTester tester) async {
    // 1. تمرير المتغيرات المطلوبة لتوليد الوجيت بشكل صحيح
    await tester.pumpWidget(
      MyApp(savedEmail: '', savedPass: '', rememberMe: false),
    );

    // 2. تحديث الفحص ليبحث عن نصوص موجودة فعلياً في تطبيقك بدلاً من العداد
    // هنا نتأكد من ظهور زر "دخول كزائر" عند تشغيل التطبيق
    expect(find.text('دخول كزائر'), findsOneWidget);
  });
}

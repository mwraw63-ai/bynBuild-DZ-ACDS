# بنية المشروع

- Flutter Material 3 مع واجهة RTL عربية.
- `AppShell` يدير حالة التنقل والبيانات محلياً.
- `Subject` و`SavedResult` نماذج بيانات قابلة للتحويل إلى JSON.
- `CalculationEngine` مستقل عن الواجهة ويستقبل `SubjectInput` ويعيد `CalculationResult`.
- `LocalStore` طبقة تخزين صغيرة تعتمد SharedPreferences وتحتفظ بكائن JSON واحد بإصدار مفتاح `v1`.
- PDF ينشأ محلياً بمكتبة `pdf`، ثم يمرر إلى مشاركة النظام.
- النسخ الاحتياطي عبارة عن JSON نصي يصدّره المستخدم ويستعيده بلصق المحتوى.
- GitHub Actions ينشئ مجلد Android تلقائياً ويبني APK Release.

## قرارات واعية
لم تُضمّن قواعد منهج جزائري أو معاملات غير موثقة. كما لم تُضف صلاحيات شبكة أو Backend. تخزين البيانات في SharedPreferences مناسب للنسخة الخفيفة الحالية، لكن عند توسع البيانات يستحسن الانتقال إلى SQLite/Drift مع migrations.

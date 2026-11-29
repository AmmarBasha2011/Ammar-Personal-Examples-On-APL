# مثال 452901 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الكلمة كما هي، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter long, map same, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452901-words-long-same-join.apl

# نقسم الجملة لكلمات
# نفلتر ونحوّل ونجمع

دالة تأكد_يساوي(فعلي, متوقع, اسم):
  لو فعلي != متوقع:
    اطبع "فشل:", اسم
    اطبع "  متوقع:", متوقع
    اطبع "  فعلي:", فعلي
    قياسي_نظام_اخرج(1)
  اطبع "ناجح:", اسم

دالة ف(s):
  r = []
  لكل w في s.تقسيم():
    لو طول(w) > 3:
      r.أضف(w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("level eye"), "level", "حالة 2")
تأكد_يساوي(ف("fox loop star fox"), "loop star", "حالة 3")
تأكد_يساوي(ف("item stone river tree orange"), "item stone river tree orange", "حالة 4")
تأكد_يساوي(ف("summer star eye dog summer loop"), "summer star summer loop", "حالة 5")

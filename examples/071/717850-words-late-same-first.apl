# مثال 717850 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة كما هي، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter late, map same, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717850-words-late-same-first.apl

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
    لو w[0] >= "m":
      r.أضف(w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("over"), "over", "حالة 2")
تأكد_يساوي(ف("apple river market dog item eye"), "river", "حالة 3")
تأكد_يساوي(ف("forest ocean winter rocket eye kayak list"), "ocean", "حالة 4")
تأكد_يساوي(ف("code eye banana planet radar jumps summer"), "planet", "حالة 5")

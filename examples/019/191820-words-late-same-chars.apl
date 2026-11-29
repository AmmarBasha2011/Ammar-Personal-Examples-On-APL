# مثال 191820 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة كما هي، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter late, map same, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191820-words-late-same-chars.apl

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
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("code rocket"), 6, "حالة 2")
تأكد_يساوي(ف("apple silver over pencil summer lazy"), 22, "حالة 3")
تأكد_يساوي(ف("purple forest noon radar tent window ocean banana"), 30, "حالة 4")
تأكد_يساوي(ف("eye ocean window bridge level kayak star item"), 15, "حالة 5")

# مثال 980755 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980755-words-nothe-same-chars.apl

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
    لو w != "the":
      r.أضف(w)
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("stone"), 5, "حالة 2")
تأكد_يساوي(ف("yellow purple apple yellow"), 23, "حالة 3")
تأكد_يساوي(ف("apple the cloud dog pencil night quick eye"), 32, "حالة 4")
تأكد_يساوي(ف("purple dog bridge eye rocket stone night cloud"), 39, "حالة 5")

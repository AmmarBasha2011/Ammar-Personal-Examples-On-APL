# مثال 979589 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق الكلمة كما هي، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter vend, map same, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979589-words-vend-same-chars.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w)
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("noon"), 0, "حالة 2")
تأكد_يساوي(ف("quick list summer summer ocean quick"), 0, "حالة 3")
تأكد_يساوي(ف("summer planet bridge stone cloud kayak night tree"), 15, "حالة 4")
تأكد_يساوي(ف("tent stone winter tent moon eye winter planet level"), 8, "حالة 5")

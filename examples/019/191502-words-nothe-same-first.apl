# مثال 191502 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191502-words-nothe-same-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("moon pencil"), "moon", "حالة 2")
تأكد_يساوي(ف("stone moon over loop summer"), "stone", "حالة 3")
تأكد_يساوي(ف("eye tree lazy purple market level dog"), "eye", "حالة 4")
تأكد_يساوي(ف("river stone tree apple radar stone loop stone"), "river", "حالة 5")

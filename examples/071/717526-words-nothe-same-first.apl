# مثال 717526 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717526-words-nothe-same-first.apl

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
تأكد_يساوي(ف("tree eye"), "tree", "حالة 2")
تأكد_يساوي(ف("radar yellow eye brown"), "radar", "حالة 3")
تأكد_يساوي(ف("silver tent light kayak apple quick summer tent"), "silver", "حالة 4")
تأكد_يساوي(ف("code lazy window item eye orange pencil window the"), "code", "حالة 5")

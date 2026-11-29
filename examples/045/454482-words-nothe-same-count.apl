# مثال 454482 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع العدد (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce count
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454482-words-nothe-same-count.apl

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
  ارجع طول(r)
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("market"), 1, "حالة 2")
تأكد_يساوي(ف("window fox star level banana"), 5, "حالة 3")
تأكد_يساوي(ف("fox level rocket window rocket quick planet over"), 8, "حالة 4")
تأكد_يساوي(ف("loop cloud orange dog window cloud"), 6, "حالة 5")

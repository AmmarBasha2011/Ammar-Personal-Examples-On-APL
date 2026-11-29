# مثال 980754 — جملة: ناخد الكلمات غير the، نطبّق الكلمة كما هي، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter nothe, map same, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980754-words-nothe-same-distinct.apl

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
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("item river"), 2, "حالة 2")
تأكد_يساوي(ف("forest the yellow purple bridge quick"), 5, "حالة 3")
تأكد_يساوي(ف("quick summer list purple silver light"), 6, "حالة 4")
تأكد_يساوي(ف("planet dog jumps rocket silver code data purple"), 8, "حالة 5")

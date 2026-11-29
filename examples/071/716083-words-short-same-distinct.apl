# مثال 716083 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق الكلمة كما هي، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter short, map same, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716083-words-short-same-distinct.apl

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
    لو طول(w) < 5:
      r.أضف(w)
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("forest"), 0, "حالة 2")
تأكد_يساوي(ف("orange tree window list jumps"), 2, "حالة 3")
تأكد_يساوي(ف("stone night orange radar brown garden winter star"), 1, "حالة 4")
تأكد_يساوي(ف("ocean brown eye forest planet banana dog"), 2, "حالة 5")

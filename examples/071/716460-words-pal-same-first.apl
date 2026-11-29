# مثال 716460 — جملة: ناخد الكلمات المتماثلة، نطبّق الكلمة كما هي، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter pal, map same, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716460-words-pal-same-first.apl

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
    لو w == w[::-1]:
      r.أضف(w)
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("apple"), "", "حالة 2")
تأكد_يساوي(ف("river quick eye forest star window"), "eye", "حالة 3")
تأكد_يساوي(ف("noon orange data radar rocket ocean data"), "noon", "حالة 4")
تأكد_يساوي(ف("yellow bridge purple night dog market noon loop"), "noon", "حالة 5")

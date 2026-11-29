# مثال 453597 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة كما هي، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter evlen, map same, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453597-words-evlen-same-revorder.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w)
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("market"), ["market"], "حالة 2")
تأكد_يساوي(ف("summer bridge planet silver dog"), ["silver", "planet", "bridge", "summer"], "حالة 3")
تأكد_يساوي(ف("winter market planet planet orange"), ["orange", "planet", "planet", "market", "winter"], "حالة 4")
تأكد_يساوي(ف("market market silver the winter eye forest brown"), ["forest", "winter", "silver", "market", "market"], "حالة 5")

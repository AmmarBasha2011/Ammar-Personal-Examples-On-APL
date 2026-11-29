# مثال 453596 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة كما هي، ونطلع مجموع الأطوال (نسخة بقيم مختلفة)
# words filter evlen, map same, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453596-words-evlen-same-chars.apl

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
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("banana"), 6, "حالة 2")
تأكد_يساوي(ف("yellow the star dog ocean orange"), 16, "حالة 3")
تأكد_يساوي(ف("fox data apple garden tree ocean brown the"), 14, "حالة 4")
تأكد_يساوي(ف("loop quick light forest winter the list radar orange"), 26, "حالة 5")

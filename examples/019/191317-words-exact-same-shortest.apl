# مثال 191317 — جملة: ناخد الكلمات اللي طولها 5 بالظبط، نطبّق الكلمة كما هي، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter exact, map same, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191317-words-exact-same-shortest.apl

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
    لو طول(w) == 5:
      r.أضف(w)
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("forest"), "", "حالة 2")
تأكد_يساوي(ف("loop purple night star brown eye"), "night", "حالة 3")
تأكد_يساوي(ف("stone dog brown code dog stone orange stone"), "stone", "حالة 4")
تأكد_يساوي(ف("night moon garden night loop banana data light forest"), "night", "حالة 5")

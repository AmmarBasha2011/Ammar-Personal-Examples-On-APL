# مثال 453416 — جملة: ناخد الكلمات المتماثلة، نطبّق الكلمة كما هي، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter pal, map same, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453416-words-pal-same-first.apl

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
تأكد_يساوي(ف("winter window"), "", "حالة 2")
تأكد_يساوي(ف("eye jumps loop lazy noon stone"), "eye", "حالة 3")
تأكد_يساوي(ف("cloud brown noon rocket quick fox data night"), "noon", "حالة 4")
تأكد_يساوي(ف("night yellow star forest summer bridge fox item over"), "", "حالة 5")

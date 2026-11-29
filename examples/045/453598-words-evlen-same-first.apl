# مثال 453598 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة كما هي، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter evlen, map same, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453598-words-evlen-same-first.apl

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
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market lazy"), "market", "حالة 2")
تأكد_يساوي(ف("stone apple pencil pencil list"), "pencil", "حالة 3")
تأكد_يساوي(ف("level code lazy cloud window lazy quick"), "code", "حالة 4")
تأكد_يساوي(ف("pencil garden radar orange brown item data"), "pencil", "حالة 5")

# مثال 716638 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة كما هي، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter evlen, map same, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716638-words-evlen-same-first.apl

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
تأكد_يساوي(ف("window cloud code"), "window", "حالة 2")
تأكد_يساوي(ف("tent tent loop planet"), "tent", "حالة 3")
تأكد_يساوي(ف("purple yellow apple garden market dog fox"), "purple", "حالة 4")
تأكد_يساوي(ف("yellow pencil forest ocean winter winter"), "yellow", "حالة 5")

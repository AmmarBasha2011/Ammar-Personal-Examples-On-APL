# مثال 453858 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter hasa, map first, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453858-words-hasa-first-longest.apl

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
    لو "a" في w:
      r.أضف(w[0])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("the"), "", "حالة 2")
تأكد_يساوي(ف("rocket pencil code garden purple"), "g", "حالة 3")
تأكد_يساوي(ف("code summer river pencil lazy tent"), "l", "حالة 4")
تأكد_يساوي(ف("level silver eye star jumps river kayak forest kayak"), "s", "حالة 5")

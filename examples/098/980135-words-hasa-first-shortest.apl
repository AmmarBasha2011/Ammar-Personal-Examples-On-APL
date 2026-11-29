# مثال 980135 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق أول حرف، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter hasa, map first, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980135-words-hasa-first-shortest.apl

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
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("the the item"), "", "حالة 2")
تأكد_يساوي(ف("purple bridge the rocket"), "", "حالة 3")
تأكد_يساوي(ف("kayak pencil data pencil stone garden"), "k", "حالة 4")
تأكد_يساوي(ف("tree purple window data night summer jumps window jumps"), "d", "حالة 5")

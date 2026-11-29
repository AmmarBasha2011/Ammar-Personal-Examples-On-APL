# مثال 716526 — جملة: ناخد الكلمات طولها زوجي، نطبّق أول حرف، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter evlen, map first, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716526-words-evlen-first-shortest.apl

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
      r.أضف(w[0])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("ocean bridge light"), "b", "حالة 2")
تأكد_يساوي(ف("silver code level fox"), "s", "حالة 3")
تأكد_يساوي(ف("tent list cloud star garden dog data"), "t", "حالة 4")
تأكد_يساوي(ف("code window quick data winter orange planet fox stone"), "c", "حالة 5")

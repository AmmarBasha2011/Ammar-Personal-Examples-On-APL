# مثال 189920 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق حروف الكلمة مرتبة، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter long, map sortw, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189920-words-long-sortw-shortest.apl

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
    لو طول(w) > 5:
      r.أضف("".ضم(sorted(w)))
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("over night yellow"), "ellowy", "حالة 2")
تأكد_يساوي(ف("purple pencil quick market window"), "elppru", "حالة 3")
تأكد_يساوي(ف("jumps radar river yellow light dog silver quick"), "ellowy", "حالة 4")
تأكد_يساوي(ف("garden moon yellow summer list market bridge window light"), "adegnr", "حالة 5")

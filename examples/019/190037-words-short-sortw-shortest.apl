# مثال 190037 — جملة: ناخد الكلمات الكلمات الأقصر من 4 حروف، نطبّق حروف الكلمة مرتبة، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter short, map sortw, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190037-words-short-sortw-shortest.apl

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
    لو طول(w) < 4:
      r.أضف("".ضم(sorted(w)))
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow orange stone"), "", "حالة 2")
تأكد_يساوي(ف("tree bridge loop list apple dog"), "dgo", "حالة 3")
تأكد_يساوي(ف("planet apple lazy item yellow silver cloud"), "", "حالة 4")
تأكد_يساوي(ف("light ocean silver summer kayak eye"), "eey", "حالة 5")

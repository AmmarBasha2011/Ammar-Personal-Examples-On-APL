# مثال 717494 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map tag, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717494-words-nothe-tag-shortest.apl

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
    لو w != "the":
      r.أضف(w[0] + str(طول(w)))
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("market summer"), "m6", "حالة 2")
تأكد_يساوي(ف("banana cloud rocket winter garden list"), "b6", "حالة 3")
تأكد_يساوي(ف("window jumps rocket light moon quick"), "w6", "حالة 4")
تأكد_يساوي(ف("cloud apple stone rocket level cloud"), "c5", "حالة 5")

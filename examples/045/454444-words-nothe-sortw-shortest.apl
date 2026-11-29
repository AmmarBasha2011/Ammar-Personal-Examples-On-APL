# مثال 454444 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter nothe, map sortw, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454444-words-nothe-sortw-shortest.apl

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
      r.أضف("".ضم(sorted(w)))
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("planet jumps"), "jmpsu", "حالة 2")
تأكد_يساوي(ف("fox brown tent moon fox"), "fox", "حالة 3")
تأكد_يساوي(ف("window cloud noon planet window yellow jumps"), "nnoo", "حالة 4")
تأكد_يساوي(ف("rocket moon market orange tree data fox yellow planet"), "fox", "حالة 5")

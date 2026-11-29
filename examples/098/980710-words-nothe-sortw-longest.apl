# مثال 980710 — جملة: ناخد الكلمات غير the، نطبّق حروف الكلمة مرتبة، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map sortw, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980710-words-nothe-sortw-longest.apl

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
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tent"), "entt", "حالة 2")
تأكد_يساوي(ف("river quick apple quick dog"), "eirrv", "حالة 3")
تأكد_يساوي(ف("the winter stone bridge data cloud"), "einrtw", "حالة 4")
تأكد_يساوي(ف("tent winter eye light level forest silver river"), "einrtw", "حالة 5")

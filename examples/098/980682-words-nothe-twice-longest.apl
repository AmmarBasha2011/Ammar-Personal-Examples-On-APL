# مثال 980682 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980682-words-nothe-twice-longest.apl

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
      r.أضف(w + w)
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window star"), "windowwindow", "حالة 2")
تأكد_يساوي(ف("noon light planet list silver"), "planetplanet", "حالة 3")
تأكد_يساوي(ف("noon pencil silver forest list kayak code"), "pencilpencil", "حالة 4")
تأكد_يساوي(ف("window forest eye forest silver level yellow the"), "windowwindow", "حالة 5")

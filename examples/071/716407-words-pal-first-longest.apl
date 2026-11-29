# مثال 716407 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرف، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter pal, map first, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716407-words-pal-first-longest.apl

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
    لو w == w[::-1]:
      r.أضف(w[0])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("radar pencil"), "r", "حالة 2")
تأكد_يساوي(ف("banana stone summer night bridge cloud"), "", "حالة 3")
تأكد_يساوي(ف("winter garden code moon winter banana night moon"), "", "حالة 4")
تأكد_يساوي(ف("fox river level planet data planet river banana"), "l", "حالة 5")

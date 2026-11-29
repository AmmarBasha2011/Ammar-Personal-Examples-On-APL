# مثال 453346 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرف، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter pal, map first, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453346-words-pal-first-longest.apl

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
تأكد_يساوي(ف("cloud fox fox"), "", "حالة 2")
تأكد_يساوي(ف("planet tent banana rocket pencil moon"), "", "حالة 3")
تأكد_يساوي(ف("night purple tree silver loop level"), "l", "حالة 4")
تأكد_يساوي(ف("eye eye code star data fox garden ocean star"), "e", "حالة 5")

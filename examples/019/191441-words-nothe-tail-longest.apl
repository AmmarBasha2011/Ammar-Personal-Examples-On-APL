# مثال 191441 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بدون أول حرف، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map tail, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191441-words-nothe-tail-longest.apl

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
      r.أضف(w[1:])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("yellow"), "ellow", "حالة 2")
تأكد_يساوي(ف("star stone ocean tree window market"), "indow", "حالة 3")
تأكد_يساوي(ف("over kayak planet banana the light moon code"), "lanet", "حالة 4")
تأكد_يساوي(ف("apple dog dog window data the"), "indow", "حالة 5")

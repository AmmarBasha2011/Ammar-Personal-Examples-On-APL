# مثال 454456 — جملة: ناخد الكلمات غير the، نطبّق أول حرف مع الطول، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter nothe, map tag, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454456-words-nothe-tag-cat.apl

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
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("orange item market"), "o6i4m6", "حالة 2")
تأكد_يساوي(ف("tent moon river yellow quick"), "t4m4r5y6q5", "حالة 3")
تأكد_يساوي(ف("cloud brown kayak garden light market data"), "c5b5k5g6l5m6d4", "حالة 4")
تأكد_يساوي(ف("bridge tent level radar kayak cloud"), "b6t4l5r5k5c5", "حالة 5")

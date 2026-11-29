# مثال 979254 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق آخر حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter short, map last, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979254-words-short-last-join.apl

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
    لو طول(w) < 6:
      r.أضف(w[-1])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("ocean dog dog"), "n g g", "حالة 2")
تأكد_يساوي(ف("summer garden summer winter"), "", "حالة 3")
تأكد_يساوي(ف("bridge lazy code orange data"), "y e a", "حالة 4")
تأكد_يساوي(ف("over lazy apple river tree cloud planet radar ocean"), "r y e r e d r n", "حالة 5")

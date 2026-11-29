# مثال 979080 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق التحويل لكبير، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter long, map upper, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979080-words-long-upper-longest.apl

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
    لو طول(w) > 5:
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("kayak forest star"), "FOREST", "حالة 2")
تأكد_يساوي(ف("stone rocket loop window kayak orange"), "ROCKET", "حالة 3")
تأكد_يساوي(ف("jumps dog yellow garden loop star item yellow"), "YELLOW", "حالة 4")
تأكد_يساوي(ف("radar moon winter market radar bridge lazy code night"), "WINTER", "حالة 5")

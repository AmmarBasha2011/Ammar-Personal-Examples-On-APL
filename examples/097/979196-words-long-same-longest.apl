# مثال 979196 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق الكلمة كما هي، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter long, map same, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979196-words-long-same-longest.apl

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
      r.أضف(w)
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("brown list"), "", "حالة 2")
تأكد_يساوي(ف("data planet market item summer"), "planet", "حالة 3")
تأكد_يساوي(ف("window kayak stone brown orange data"), "window", "حالة 4")
تأكد_يساوي(ف("moon apple tree quick eye pencil eye purple"), "pencil", "حالة 5")

# مثال 189832 — جملة: ناخد الكلمات الكلمات الأطول من 4 حروف، نطبّق التحويل لكبير، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter long, map upper, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189832-words-long-upper-longest.apl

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
    لو طول(w) > 4:
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tree"), "", "حالة 2")
تأكد_يساوي(ف("stone eye level yellow light"), "YELLOW", "حالة 3")
تأكد_يساوي(ف("banana night radar over apple noon quick"), "BANANA", "حالة 4")
تأكد_يساوي(ف("over data winter yellow market tree code ocean"), "WINTER", "حالة 5")

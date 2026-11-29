# مثال 189971 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق التحويل لكبير، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter short, map upper, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/018/189971-words-short-upper-longest.apl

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
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("tent bridge"), "TENT", "حالة 2")
تأكد_يساوي(ف("rocket stone garden light rocket"), "STONE", "حالة 3")
تأكد_يساوي(ف("data orange list silver light jumps the kayak"), "LIGHT", "حالة 4")
تأكد_يساوي(ف("brown purple light rocket summer code level noon cloud"), "BROWN", "حالة 5")

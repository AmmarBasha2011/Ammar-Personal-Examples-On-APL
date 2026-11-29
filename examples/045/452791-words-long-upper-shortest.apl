# مثال 452791 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق التحويل لكبير، ونطلع أقصر عنصر (نسخة بقيم مختلفة)
# words filter long, map upper, reduce shortest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452791-words-long-upper-shortest.apl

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
    لو طول(y) < طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("window window"), "WINDOW", "حالة 2")
تأكد_يساوي(ف("light forest the tree forest cloud"), "FOREST", "حالة 3")
تأكد_يساوي(ف("code banana planet banana dog"), "BANANA", "حالة 4")
تأكد_يساوي(ف("market ocean pencil star item moon summer garden"), "MARKET", "حالة 5")

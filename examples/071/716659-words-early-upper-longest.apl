# مثال 716659 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق التحويل لكبير، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter early, map upper, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716659-words-early-upper-longest.apl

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
    لو w[0] < "m":
      r.أضف(w.علوي())
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("data data ocean"), "DATA", "حالة 2")
تأكد_يساوي(ف("jumps lazy market river light star"), "JUMPS", "حالة 3")
تأكد_يساوي(ف("yellow rocket the tent tent item"), "ITEM", "حالة 4")
تأكد_يساوي(ف("brown banana star light dog banana stone"), "BANANA", "حالة 5")

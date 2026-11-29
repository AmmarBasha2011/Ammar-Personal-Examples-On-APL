# مثال 190703 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter early, map first, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190703-words-early-first-longest.apl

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
      r.أضف(w[0])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("pencil list garden"), "l", "حالة 2")
تأكد_يساوي(ف("garden window item over brown purple"), "g", "حالة 3")
تأكد_يساوي(ف("tree summer orange radar banana purple star the"), "b", "حالة 4")
تأكد_يساوي(ف("code stone fox lazy ocean moon fox yellow noon"), "c", "حالة 5")

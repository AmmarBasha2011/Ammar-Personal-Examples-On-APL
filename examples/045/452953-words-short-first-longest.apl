# مثال 452953 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق أول حرف، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter short, map first, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452953-words-short-first-longest.apl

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
      r.أضف(w[0])
  لو طول(r) == 0:
    ارجع ""
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden purple level"), "l", "حالة 2")
تأكد_يساوي(ف("garden apple eye apple planet"), "a", "حالة 3")
تأكد_يساوي(ف("dog cloud forest eye banana noon banana star"), "d", "حالة 4")
تأكد_يساوي(ف("radar loop yellow tent item window lazy stone"), "r", "حالة 5")

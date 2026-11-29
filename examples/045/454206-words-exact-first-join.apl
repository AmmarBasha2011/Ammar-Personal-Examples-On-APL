# مثال 454206 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق أول حرف، ونطلع الدمج بمسافة (نسخة بقيم مختلفة)
# words filter exact, map first, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454206-words-exact-first-join.apl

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
    لو طول(w) == 4:
      r.أضف(w[0])
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("rocket window stone"), "", "حالة 2")
تأكد_يساوي(ف("purple rocket purple tent silver"), "t", "حالة 3")
تأكد_يساوي(ف("market data tree the rocket"), "d t", "حالة 4")
تأكد_يساوي(ف("banana cloud river ocean moon kayak river window quick"), "m", "حالة 5")

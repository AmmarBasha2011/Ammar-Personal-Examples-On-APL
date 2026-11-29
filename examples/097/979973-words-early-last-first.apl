# مثال 979973 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق آخر حرف، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter early, map last, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979973-words-early-last-first.apl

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
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("planet summer eye"), "e", "حالة 2")
تأكد_يساوي(ف("jumps night quick tree radar orange"), "s", "حالة 3")
تأكد_يساوي(ف("kayak river rocket cloud banana cloud river"), "k", "حالة 4")
تأكد_يساوي(ف("winter noon yellow lazy bridge yellow window item"), "y", "حالة 5")

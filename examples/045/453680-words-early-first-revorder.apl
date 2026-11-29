# مثال 453680 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter early, map first, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453680-words-early-first-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge"), ["b"], "حالة 2")
تأكد_يساوي(ف("light window level yellow the"), ["l", "l"], "حالة 3")
تأكد_يساوي(ف("radar silver dog tree radar loop loop tent"), ["l", "l", "d"], "حالة 4")
تأكد_يساوي(ف("bridge star jumps pencil loop cloud tent"), ["c", "l", "j", "b"], "حالة 5")

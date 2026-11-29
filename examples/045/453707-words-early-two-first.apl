# مثال 453707 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرفين، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter early, map two, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453707-words-early-two-first.apl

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
      r.أضف(w[:2])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("loop noon rocket"), "lo", "حالة 2")
تأكد_يساوي(ف("dog item lazy silver"), "do", "حالة 3")
تأكد_يساوي(ف("radar bridge ocean forest lazy garden"), "br", "حالة 4")
تأكد_يساوي(ف("cloud noon noon forest planet banana banana the fox"), "cl", "حالة 5")

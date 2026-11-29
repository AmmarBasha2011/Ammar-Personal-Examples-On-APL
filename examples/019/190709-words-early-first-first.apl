# مثال 190709 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق أول حرف، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter early, map first, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190709-words-early-first-first.apl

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
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("winter ocean banana"), "b", "حالة 2")
تأكد_يساوي(ف("list the brown code loop eye"), "l", "حالة 3")
تأكد_يساوي(ف("ocean purple data orange radar loop jumps"), "d", "حالة 4")
تأكد_يساوي(ف("light summer orange list pencil cloud tent"), "l", "حالة 5")

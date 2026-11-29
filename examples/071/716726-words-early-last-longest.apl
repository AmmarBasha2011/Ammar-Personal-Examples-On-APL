# مثال 716726 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق آخر حرف، ونطلع أطول عنصر (نسخة بقيم مختلفة)
# words filter early, map last, reduce longest
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716726-words-early-last-longest.apl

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
  b = r[0]
  لكل y في r:
    لو طول(y) > طول(b):
      b = y
  ارجع b
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item noon purple"), "m", "حالة 2")
تأكد_يساوي(ف("loop dog item light"), "p", "حالة 3")
تأكد_يساوي(ف("level loop bridge summer river"), "l", "حالة 4")
تأكد_يساوي(ف("winter radar orange night stone garden moon planet winter"), "n", "حالة 5")

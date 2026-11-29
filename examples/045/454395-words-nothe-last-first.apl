# مثال 454395 — جملة: ناخد الكلمات غير the، نطبّق آخر حرف، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter nothe, map last, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454395-words-nothe-last-first.apl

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
    لو w != "the":
      r.أضف(w[-1])
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("level level fox"), "l", "حالة 2")
تأكد_يساوي(ف("dog noon lazy planet"), "g", "حالة 3")
تأكد_يساوي(ف("yellow planet tent ocean yellow"), "w", "حالة 4")
تأكد_يساوي(ف("garden brown noon quick stone summer market planet tree"), "n", "حالة 5")

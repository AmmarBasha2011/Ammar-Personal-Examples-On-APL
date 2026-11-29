# مثال 979319 — جملة: ناخد الكلمات الكلمات الأقصر من 4 حروف، نطبّق الكلمة بين نجمتين، ونطلع أول عنصر (نسخة بقيم مختلفة)
# words filter short, map stars, reduce first
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979319-words-short-stars-first.apl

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
    لو طول(w) < 4:
      r.أضف("*" + w + "*")
  لو طول(r) == 0:
    ارجع ""
  ارجع r[0]
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("radar radar eye"), "*eye*", "حالة 2")
تأكد_يساوي(ف("the rocket list quick window yellow"), "*the*", "حالة 3")
تأكد_يساوي(ف("light tent window level window apple banana quick"), "", "حالة 4")
تأكد_يساوي(ف("dog rocket river tent the market the lazy"), "*dog*", "حالة 5")

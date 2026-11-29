# مثال 979317 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق الكلمة بين نجمتين، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter short, map stars, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979317-words-short-stars-distinct.apl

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
      r.أضف("*" + w + "*")
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("summer window dog"), 1, "حالة 2")
تأكد_يساوي(ف("forest the banana planet"), 1, "حالة 3")
تأكد_يساوي(ف("window loop kayak planet bridge winter jumps"), 3, "حالة 4")
تأكد_يساوي(ف("pencil window window garden brown star"), 2, "حالة 5")

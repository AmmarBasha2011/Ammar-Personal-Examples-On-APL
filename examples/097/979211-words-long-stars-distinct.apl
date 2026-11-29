# مثال 979211 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الكلمة بين نجمتين، ونطلع عدد المختلف (نسخة بقيم مختلفة)
# words filter long, map stars, reduce distinct
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979211-words-long-stars-distinct.apl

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
    لو طول(w) > 3:
      r.أضف("*" + w + "*")
  ارجع طول(set(r))
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("garden planet"), 2, "حالة 2")
تأكد_يساوي(ف("item silver winter stone"), 4, "حالة 3")
تأكد_يساوي(ف("tent window ocean loop brown tree apple apple"), 7, "حالة 4")
تأكد_يساوي(ف("jumps over dog noon fox kayak yellow yellow silver"), 6, "حالة 5")

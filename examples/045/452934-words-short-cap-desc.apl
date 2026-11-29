# مثال 452934 — جملة: ناخد الكلمات الكلمات الأقصر من 6 حروف، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter short, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452934-words-short-cap-desc.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest forest"), [], "حالة 2")
تأكد_يساوي(ف("purple cloud bridge light yellow"), ["Light", "Cloud"], "حالة 3")
تأكد_يساوي(ف("night river the window fox night"), ["The", "River", "Night", "Night", "Fox"], "حالة 4")
تأكد_يساوي(ف("tent yellow brown stone silver river"), ["Tent", "Stone", "River", "Brown"], "حالة 5")

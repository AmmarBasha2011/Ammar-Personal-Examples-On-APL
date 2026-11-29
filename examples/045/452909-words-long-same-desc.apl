# مثال 452909 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter long, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452909-words-long-same-desc.apl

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
    لو طول(w) > 5:
      r.أضف(w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple"), [], "حالة 2")
تأكد_يساوي(ف("brown loop silver stone"), ["silver"], "حالة 3")
تأكد_يساوي(ف("summer kayak silver tent forest tree star"), ["summer", "silver", "forest"], "حالة 4")
تأكد_يساوي(ف("tent jumps ocean winter cloud moon window light"), ["winter", "window"], "حالة 5")

# مثال 980000 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter early, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/980000-words-early-twice-desc.apl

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
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar silver ocean"), [], "حالة 2")
تأكد_يساوي(ف("quick tent list yellow"), ["listlist"], "حالة 3")
تأكد_يساوي(ف("yellow silver market garden tent quick light"), ["lightlight", "gardengarden"], "حالة 4")
تأكد_يساوي(ف("window night moon level tree item"), ["levellevel", "itemitem"], "حالة 5")

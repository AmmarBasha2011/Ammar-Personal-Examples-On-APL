# مثال 453375 — جملة: ناخد الكلمات المتماثلة، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter pal, map twice, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453375-words-pal-twice-sorted.apl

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
    لو w == w[::-1]:
      r.أضف(w + w)
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("loop tree pencil"), [], "حالة 2")
تأكد_يساوي(ف("window yellow level item dog pencil"), ["levellevel"], "حالة 3")
تأكد_يساوي(ف("over the market silver banana kayak quick"), ["kayakkayak"], "حالة 4")
تأكد_يساوي(ف("stone yellow purple lazy winter loop winter"), [], "حالة 5")

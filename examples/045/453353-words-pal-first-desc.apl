# مثال 453353 — جملة: ناخد الكلمات المتماثلة، نطبّق أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter pal, map first, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453353-words-pal-first-desc.apl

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
      r.أضف(w[0])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("summer"), [], "حالة 2")
تأكد_يساوي(ف("stone brown garden tent the apple"), [], "حالة 3")
تأكد_يساوي(ف("tent radar light stone brown radar apple"), ["r", "r"], "حالة 4")
تأكد_يساوي(ف("dog level night list tree forest stone tree"), ["l"], "حالة 5")

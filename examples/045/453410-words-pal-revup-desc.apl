# مثال 453410 — جملة: ناخد الكلمات المتماثلة، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter pal, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453410-words-pal-revup-desc.apl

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
      r.أضف(w[::-1].علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("market bridge forest"), [], "حالة 2")
تأكد_يساوي(ف("star noon yellow level winter banana"), ["NOON", "LEVEL"], "حالة 3")
تأكد_يساوي(ف("stone dog banana purple code yellow orange over"), [], "حالة 4")
تأكد_يساوي(ف("data light tree noon loop light quick"), ["NOON"], "حالة 5")

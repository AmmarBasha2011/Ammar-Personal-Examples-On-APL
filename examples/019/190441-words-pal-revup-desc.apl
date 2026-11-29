# مثال 190441 — جملة: ناخد الكلمات المتماثلة، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter pal, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190441-words-pal-revup-desc.apl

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
تأكد_يساوي(ف("winter window tent"), [], "حالة 2")
تأكد_يساوي(ف("tent rocket radar winter yellow"), ["RADAR"], "حالة 3")
تأكد_يساوي(ف("tree market data forest eye moon"), ["EYE"], "حالة 4")
تأكد_يساوي(ف("kayak bridge code level brown eye"), ["LEVEL", "KAYAK", "EYE"], "حالة 5")

# مثال 190931 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter hasa, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190931-words-hasa-twice-desc.apl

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
    لو "a" في w:
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("loop tent ocean"), ["oceanocean"], "حالة 2")
تأكد_يساوي(ف("window lazy garden moon"), ["lazylazy", "gardengarden"], "حالة 3")
تأكد_يساوي(ف("bridge yellow winter the kayak"), ["kayakkayak"], "حالة 4")
تأكد_يساوي(ف("forest night apple fox night radar brown bridge"), ["radarradar", "appleapple"], "حالة 5")

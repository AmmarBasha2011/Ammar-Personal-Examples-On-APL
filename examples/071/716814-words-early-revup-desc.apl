# مثال 716814 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter early, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716814-words-early-revup-desc.apl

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
      r.أضف(w[::-1].علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple forest lazy"), ["YZAL", "TSEROF", "ELPPA"], "حالة 2")
تأكد_يساوي(ف("level eye winter item"), ["METI", "LEVEL", "EYE"], "حالة 3")
تأكد_يساوي(ف("radar tree winter star radar eye"), ["EYE"], "حالة 4")
تأكد_يساوي(ف("dog code noon stone tree loop"), ["POOL", "GOD", "EDOC"], "حالة 5")

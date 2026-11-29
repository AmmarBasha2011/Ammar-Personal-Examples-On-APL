# مثال 190805 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter early, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190805-words-early-revup-desc.apl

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
تأكد_يساوي(ف("apple code"), ["ELPPA", "EDOC"], "حالة 2")
تأكد_يساوي(ف("over purple garden window"), ["NEDRAG"], "حالة 3")
تأكد_يساوي(ف("brown purple light brown night river banana loop"), ["THGIL", "POOL", "NWORB", "NWORB", "ANANAB"], "حالة 4")
تأكد_يساوي(ف("silver loop star rocket jumps eye banana purple dog"), ["SPMUJ", "POOL", "GOD", "EYE", "ANANAB"], "حالة 5")

# مثال 715967 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter long, map revup, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715967-words-long-revup-desc.apl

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
    لو طول(w) > 3:
      r.أضف(w[::-1].علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple"), ["ELPPA"], "حالة 2")
تأكد_يساوي(ف("eye list list tree light noon"), ["TSIL", "TSIL", "THGIL", "NOON", "EERT"], "حالة 3")
تأكد_يساوي(ف("winter the star bridge data loop yellow code"), ["WOLLEY", "RETNIW", "RATS", "POOL", "EGDIRB", "EDOC", "ATAD"], "حالة 4")
تأكد_يساوي(ف("fox silver market item loop fox summer"), ["TEKRAM", "REVLIS", "REMMUS", "POOL", "METI"], "حالة 5")

# مثال 454088 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454088-words-uniq-twice-desc.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("data"), [], "حالة 2")
تأكد_يساوي(ف("over night moon ocean list code"), ["overover", "oceanocean", "nightnight", "listlist", "codecode"], "حالة 3")
تأكد_يساوي(ف("forest bridge fox banana noon dog rocket"), ["rocketrocket", "foxfox", "forestforest", "dogdog", "bridgebridge"], "حالة 4")
تأكد_يساوي(ف("banana kayak over eye tree summer purple moon"), ["overover"], "حالة 5")

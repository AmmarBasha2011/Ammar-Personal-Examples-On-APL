# مثال 453532 — جملة: ناخد الكلمات طولها زوجي، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453532-words-evlen-twice-desc.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the"), [], "حالة 2")
تأكد_يساوي(ف("bridge data planet window star apple"), ["windowwindow", "starstar", "planetplanet", "datadata", "bridgebridge"], "حالة 3")
تأكد_يساوي(ف("ocean planet level data ocean code"), ["planetplanet", "datadata", "codecode"], "حالة 4")
تأكد_يساوي(ف("stone data eye stone tree banana window"), ["windowwindow", "treetree", "datadata", "bananabanana"], "حالة 5")

# مثال 454926 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454926-words-manyv-twice-desc.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("bridge eye"), ["eyeeye", "bridgebridge"], "حالة 2")
تأكد_يساوي(ف("pencil loop ocean garden the planet"), ["planetplanet", "pencilpencil", "oceanocean", "looploop", "gardengarden"], "حالة 3")
تأكد_يساوي(ف("planet light radar lazy over lazy river planet"), ["riverriver", "radarradar", "planetplanet", "planetplanet", "overover"], "حالة 4")
تأكد_يساوي(ف("market window the noon level item pencil lazy"), ["windowwindow", "pencilpencil", "noonnoon", "marketmarket", "levellevel", "itemitem"], "حالة 5")

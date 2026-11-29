# مثال 190290 — جملة: ناخد الكلمات اللي تنتهي بحرف متحرك، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter vend, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190290-words-vend-twice-desc.apl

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
    لو w[-1] في "aeiou":
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest river loop"), [], "حالة 2")
تأكد_يساوي(ف("silver stone star stone winter tree"), ["treetree", "stonestone", "stonestone"], "حالة 3")
تأكد_يساوي(ف("lazy tent garden bridge data stone banana item"), ["stonestone", "datadata", "bridgebridge", "bananabanana"], "حالة 4")
تأكد_يساوي(ف("kayak market planet light brown cloud tent lazy moon"), [], "حالة 5")

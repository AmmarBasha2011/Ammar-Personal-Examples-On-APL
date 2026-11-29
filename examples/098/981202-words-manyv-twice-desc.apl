# مثال 981202 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981202-words-manyv-twice-desc.apl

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
تأكد_يساوي(ف("loop"), ["looploop"], "حالة 2")
تأكد_يساوي(ف("brown jumps tree ocean winter fox"), ["winterwinter", "treetree", "oceanocean"], "حالة 3")
تأكد_يساوي(ف("lazy dog garden cloud eye"), ["gardengarden", "eyeeye", "cloudcloud"], "حالة 4")
تأكد_يساوي(ف("ocean level item silver tree winter purple forest"), ["winterwinter", "treetree", "silversilver", "purplepurple", "oceanocean", "levellevel", "itemitem", "forestforest"], "حالة 5")

# مثال 191947 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191947-words-manyv-twice-desc.apl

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
تأكد_يساوي(ف("apple tree"), ["treetree", "appleapple"], "حالة 2")
تأكد_يساوي(ف("winter over rocket light cloud"), ["winterwinter", "rocketrocket", "overover", "cloudcloud"], "حالة 3")
تأكد_يساوي(ف("fox data yellow kayak dog"), ["yellowyellow", "kayakkayak", "datadata"], "حالة 4")
تأكد_يساوي(ف("silver tree star kayak eye garden moon light apple"), ["treetree", "silversilver", "moonmoon", "kayakkayak", "gardengarden", "eyeeye", "appleapple"], "حالة 5")

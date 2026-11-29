# مثال 981270 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981270-words-manyv-same-desc.apl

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
      r.أضف(w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("quick"), ["quick"], "حالة 2")
تأكد_يساوي(ف("dog moon winter item bridge window"), ["winter", "window", "moon", "item", "bridge"], "حالة 3")
تأكد_يساوي(ف("pencil data tree item eye brown stone"), ["tree", "stone", "pencil", "item", "eye", "data"], "حالة 4")
تأكد_يساوي(ف("banana list forest radar eye winter bridge"), ["winter", "radar", "forest", "eye", "bridge", "banana"], "حالة 5")

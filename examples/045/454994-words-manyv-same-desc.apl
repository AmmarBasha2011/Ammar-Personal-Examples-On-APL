# مثال 454994 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454994-words-manyv-same-desc.apl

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
تأكد_يساوي(ف("kayak over stone"), ["stone", "over", "kayak"], "حالة 2")
تأكد_يساوي(ف("eye noon tree pencil loop moon"), ["tree", "pencil", "noon", "moon", "loop", "eye"], "حالة 3")
تأكد_يساوي(ف("data garden dog garden summer fox stone eye"), ["summer", "stone", "garden", "garden", "eye", "data"], "حالة 4")
تأكد_يساوي(ف("star market radar quick winter quick"), ["winter", "radar", "quick", "quick", "market"], "حالة 5")

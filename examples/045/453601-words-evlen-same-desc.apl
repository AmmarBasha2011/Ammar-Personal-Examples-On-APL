# مثال 453601 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453601-words-evlen-same-desc.apl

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
      r.أضف(w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("cloud"), [], "حالة 2")
تأكد_يساوي(ف("bridge window kayak star"), ["window", "star", "bridge"], "حالة 3")
تأكد_يساوي(ف("garden list pencil planet level"), ["planet", "pencil", "list", "garden"], "حالة 4")
تأكد_يساوي(ف("moon stone winter planet apple fox"), ["winter", "planet", "moon"], "حالة 5")

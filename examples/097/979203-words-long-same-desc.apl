# مثال 979203 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter long, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979203-words-long-same-desc.apl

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
      r.أضف(w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("winter star rocket"), ["winter", "star", "rocket"], "حالة 2")
تأكد_يساوي(ف("purple night list lazy dog"), ["purple", "night", "list", "lazy"], "حالة 3")
تأكد_يساوي(ف("forest over silver light tent night kayak"), ["tent", "silver", "over", "night", "light", "kayak", "forest"], "حالة 4")
تأكد_يساوي(ف("jumps lazy stone tent planet code"), ["tent", "stone", "planet", "lazy", "jumps", "code"], "حالة 5")

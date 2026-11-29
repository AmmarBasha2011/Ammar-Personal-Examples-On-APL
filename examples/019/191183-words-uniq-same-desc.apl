# مثال 191183 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191183-words-uniq-same-desc.apl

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
      r.أضف(w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("jumps light eye"), ["light", "jumps"], "حالة 2")
تأكد_يساوي(ف("level eye orange garden over"), ["over", "orange", "garden"], "حالة 3")
تأكد_يساوي(ف("the kayak winter light river"), ["winter", "the", "light"], "حالة 4")
تأكد_يساوي(ف("radar code rocket lazy lazy winter"), ["winter", "rocket", "lazy", "lazy", "code"], "حالة 5")

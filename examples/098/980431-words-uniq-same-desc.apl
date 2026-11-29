# مثال 980431 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980431-words-uniq-same-desc.apl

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
تأكد_يساوي(ف("pencil light"), ["pencil", "light"], "حالة 2")
تأكد_يساوي(ف("star winter dog garden"), ["winter", "star", "garden", "dog"], "حالة 3")
تأكد_يساوي(ف("orange river radar dog banana market the"), ["the", "orange", "market", "dog"], "حالة 4")
تأكد_يساوي(ف("fox code window apple garden apple orange garden brown"), ["orange", "garden", "garden", "fox", "code", "brown"], "حالة 5")

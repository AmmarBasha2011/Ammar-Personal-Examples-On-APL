# مثال 717340 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter exact, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717340-words-exact-same-desc.apl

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
    لو طول(w) == 6:
      r.أضف(w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("window"), ["window"], "حالة 2")
تأكد_يساوي(ف("eye stone yellow eye"), ["yellow"], "حالة 3")
تأكد_يساوي(ف("eye tree tent ocean over"), [], "حالة 4")
تأكد_يساوي(ف("list purple radar night ocean pencil the summer"), ["summer", "purple", "pencil"], "حالة 5")

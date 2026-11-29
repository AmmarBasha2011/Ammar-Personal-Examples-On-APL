# مثال 981081 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter late, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981081-words-late-same-desc.apl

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
    لو w[0] >= "m":
      r.أضف(w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown garden window"), ["window"], "حالة 2")
تأكد_يساوي(ف("winter dog tree forest"), ["winter", "tree"], "حالة 3")
تأكد_يساوي(ف("over light winter data quick data planet orange"), ["winter", "quick", "planet", "over", "orange"], "حالة 4")
تأكد_يساوي(ف("list rocket river river item cloud planet"), ["rocket", "river", "river", "planet"], "حالة 5")

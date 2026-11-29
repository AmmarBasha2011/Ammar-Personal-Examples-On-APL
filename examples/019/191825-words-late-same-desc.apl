# مثال 191825 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter late, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191825-words-late-same-desc.apl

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
تأكد_يساوي(ف("river pencil"), ["river", "pencil"], "حالة 2")
تأكد_يساوي(ف("the lazy level orange garden"), ["the", "orange"], "حالة 3")
تأكد_يساوي(ف("silver yellow winter window pencil light"), ["yellow", "winter", "window", "silver", "pencil"], "حالة 4")
تأكد_يساوي(ف("market brown star river purple yellow river"), ["yellow", "star", "river", "river", "purple", "market"], "حالة 5")

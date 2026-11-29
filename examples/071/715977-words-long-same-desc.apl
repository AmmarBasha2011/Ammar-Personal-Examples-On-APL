# مثال 715977 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق الكلمة كما هي، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter long, map same, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715977-words-long-same-desc.apl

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
    لو طول(w) > 5:
      r.أضف(w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("pencil dog"), ["pencil"], "حالة 2")
تأكد_يساوي(ف("yellow fox rocket jumps"), ["yellow", "rocket"], "حالة 3")
تأكد_يساوي(ف("window banana night silver river pencil jumps jumps"), ["window", "silver", "pencil", "banana"], "حالة 4")
تأكد_يساوي(ف("summer night purple market quick star"), ["summer", "purple", "market"], "حالة 5")

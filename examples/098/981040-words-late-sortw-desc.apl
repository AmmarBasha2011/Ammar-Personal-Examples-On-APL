# مثال 981040 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق حروف الكلمة مرتبة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter late, map sortw, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981040-words-late-sortw-desc.apl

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
      r.أضف("".ضم(sorted(w)))
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tree brown"), ["eert"], "حالة 2")
تأكد_يساوي(ف("item stone code market tree eye"), ["enost", "eert", "aekmrt"], "حالة 3")
تأكد_يساوي(ف("moon star brown stone window"), ["mnoo", "enost", "dinoww", "arst"], "حالة 4")
تأكد_يساوي(ف("planet code noon forest lazy data tree"), ["nnoo", "eert", "aelnpt"], "حالة 5")

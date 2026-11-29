# مثال 981012 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter late, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981012-words-late-twice-desc.apl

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
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item planet"), ["planetplanet"], "حالة 2")
تأكد_يساوي(ف("dog apple garden star market lazy"), ["starstar", "marketmarket"], "حالة 3")
تأكد_يساوي(ف("the market over orange yellow tent"), ["yellowyellow", "thethe", "tenttent", "overover", "orangeorange", "marketmarket"], "حالة 4")
تأكد_يساوي(ف("silver night brown yellow window lazy market ocean summer"), ["yellowyellow", "windowwindow", "summersummer", "silversilver", "oceanocean", "nightnight", "marketmarket"], "حالة 5")

# مثال 191757 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter late, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191757-words-late-twice-desc.apl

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
تأكد_يساوي(ف("over"), ["overover"], "حالة 2")
تأكد_يساوي(ف("forest kayak star over"), ["starstar", "overover"], "حالة 3")
تأكد_يساوي(ف("planet item loop ocean jumps silver stone"), ["stonestone", "silversilver", "planetplanet", "oceanocean"], "حالة 4")
تأكد_يساوي(ف("star eye silver quick code rocket"), ["starstar", "silversilver", "rocketrocket", "quickquick"], "حالة 5")

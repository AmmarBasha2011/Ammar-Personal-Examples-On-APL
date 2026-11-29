# مثال 454424 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454424-words-nothe-twice-desc.apl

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
    لو w != "the":
      r.أضف(w + w)
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("night window purple"), ["windowwindow", "purplepurple", "nightnight"], "حالة 2")
تأكد_يساوي(ف("market noon tent lazy cloud"), ["tenttent", "noonnoon", "marketmarket", "lazylazy", "cloudcloud"], "حالة 3")
تأكد_يساوي(ف("quick cloud quick data eye eye star lazy"), ["starstar", "quickquick", "quickquick", "lazylazy", "eyeeye", "eyeeye", "datadata", "cloudcloud"], "حالة 4")
تأكد_يساوي(ف("stone orange silver stone level orange pencil"), ["stonestone", "stonestone", "silversilver", "pencilpencil", "orangeorange", "orangeorange", "levellevel"], "حالة 5")

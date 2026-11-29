# مثال 980691 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980691-words-nothe-twice-desc.apl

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
تأكد_يساوي(ف("light"), ["lightlight"], "حالة 2")
تأكد_يساوي(ف("banana moon list light"), ["moonmoon", "listlist", "lightlight", "bananabanana"], "حالة 3")
تأكد_يساوي(ف("banana radar tree kayak forest pencil"), ["treetree", "radarradar", "pencilpencil", "kayakkayak", "forestforest", "bananabanana"], "حالة 4")
تأكد_يساوي(ف("planet purple silver river radar loop over"), ["silversilver", "riverriver", "radarradar", "purplepurple", "planetplanet", "overover", "looploop"], "حالة 5")

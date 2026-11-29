# مثال 454420 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter nothe, map twice, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454420-words-nothe-twice-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("level brown level"), ["levellevel", "brownbrown", "levellevel"], "حالة 2")
تأكد_يساوي(ف("apple ocean data lazy"), ["lazylazy", "datadata", "oceanocean", "appleapple"], "حالة 3")
تأكد_يساوي(ف("the banana radar banana yellow silver apple"), ["appleapple", "silversilver", "yellowyellow", "bananabanana", "radarradar", "bananabanana"], "حالة 4")
تأكد_يساوي(ف("banana list loop winter tent radar pencil market"), ["marketmarket", "pencilpencil", "radarradar", "tenttent", "winterwinter", "looploop", "listlist", "bananabanana"], "حالة 5")

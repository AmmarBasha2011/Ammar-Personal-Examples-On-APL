# مثال 980597 — جملة: ناخد الكلمات غير the، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980597-words-nothe-upper-desc.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("market tree"), ["TREE", "MARKET"], "حالة 2")
تأكد_يساوي(ف("stone stone river item"), ["STONE", "STONE", "RIVER", "ITEM"], "حالة 3")
تأكد_يساوي(ف("tent forest kayak list light winter"), ["WINTER", "TENT", "LIST", "LIGHT", "KAYAK", "FOREST"], "حالة 4")
تأكد_يساوي(ف("bridge yellow light star orange rocket eye noon pencil"), ["YELLOW", "STAR", "ROCKET", "PENCIL", "ORANGE", "NOON", "LIGHT", "EYE", "BRIDGE"], "حالة 5")

# مثال 454646 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter late, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454646-words-late-upper-desc.apl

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
      r.أضف(w.علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("quick banana"), ["QUICK"], "حالة 2")
تأكد_يساوي(ف("kayak summer radar winter tent"), ["WINTER", "TENT", "SUMMER", "RADAR"], "حالة 3")
تأكد_يساوي(ف("loop summer summer quick list bridge pencil data"), ["SUMMER", "SUMMER", "QUICK", "PENCIL"], "حالة 4")
تأكد_يساوي(ف("star night garden bridge code market"), ["STAR", "NIGHT", "MARKET"], "حالة 5")

# مثال 717691 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter late, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717691-words-late-upper-desc.apl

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
تأكد_يساوي(ف("over planet cloud"), ["PLANET", "OVER"], "حالة 2")
تأكد_يساوي(ف("planet rocket orange star planet noon"), ["STAR", "ROCKET", "PLANET", "PLANET", "ORANGE", "NOON"], "حالة 3")
تأكد_يساوي(ف("rocket jumps market tent river level planet"), ["TENT", "ROCKET", "RIVER", "PLANET", "MARKET"], "حالة 4")
تأكد_يساوي(ف("garden dog night night apple code noon lazy"), ["NOON", "NIGHT", "NIGHT"], "حالة 5")

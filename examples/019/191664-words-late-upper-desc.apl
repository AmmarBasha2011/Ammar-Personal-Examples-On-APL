# مثال 191664 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter late, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191664-words-late-upper-desc.apl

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
تأكد_يساوي(ف("star stone river"), ["STONE", "STAR", "RIVER"], "حالة 2")
تأكد_يساوي(ف("summer stone moon noon"), ["SUMMER", "STONE", "NOON", "MOON"], "حالة 3")
تأكد_يساوي(ف("data brown data silver noon purple orange over"), ["SILVER", "PURPLE", "OVER", "ORANGE", "NOON"], "حالة 4")
تأكد_يساوي(ف("ocean market fox tree stone orange lazy brown"), ["TREE", "STONE", "ORANGE", "OCEAN", "MARKET"], "حالة 5")

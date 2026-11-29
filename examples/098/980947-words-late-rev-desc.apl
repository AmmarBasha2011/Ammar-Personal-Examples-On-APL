# مثال 980947 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق عكس الكلمة، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter late, map rev, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980947-words-late-rev-desc.apl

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
      r.أضف(w[::-1])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("window silver"), ["wodniw", "revlis"], "حالة 2")
تأكد_يساوي(ف("loop fox quick bridge window banana"), ["wodniw", "kciuq"], "حالة 3")
تأكد_يساوي(ف("purple brown tree eye ocean cloud loop bridge"), ["naeco", "elprup", "eert"], "حالة 4")
تأكد_يساوي(ف("night window yellow dog cloud lazy"), ["wolley", "wodniw", "thgin"], "حالة 5")

# مثال 191832 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191832-words-late-stars-sorted.apl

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
      r.أضف("*" + w + "*")
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("garden loop"), [], "حالة 2")
تأكد_يساوي(ف("level garden dog planet summer"), ["*planet*", "*summer*"], "حالة 3")
تأكد_يساوي(ف("garden tent bridge forest winter banana apple window"), ["*tent*", "*window*", "*winter*"], "حالة 4")
تأكد_يساوي(ف("silver brown ocean noon kayak stone"), ["*noon*", "*ocean*", "*silver*", "*stone*"], "حالة 5")

# مثال 717543 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717543-words-nothe-stars-desc.apl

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
      r.أضف("*" + w + "*")
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("lazy"), ["*lazy*"], "حالة 2")
تأكد_يساوي(ف("brown ocean quick code planet silver"), ["*silver*", "*quick*", "*planet*", "*ocean*", "*code*", "*brown*"], "حالة 3")
تأكد_يساوي(ف("the loop jumps moon yellow data river"), ["*yellow*", "*river*", "*moon*", "*loop*", "*jumps*", "*data*"], "حالة 4")
تأكد_يساوي(ف("radar data moon banana summer forest dog"), ["*summer*", "*radar*", "*moon*", "*forest*", "*dog*", "*data*", "*banana*"], "حالة 5")

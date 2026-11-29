# مثال 454385 — جملة: ناخد الكلمات غير the، نطبّق أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map first, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454385-words-nothe-first-desc.apl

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
      r.أضف(w[0])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("banana rocket"), ["r", "b"], "حالة 2")
تأكد_يساوي(ف("garden purple cloud banana"), ["p", "g", "c", "b"], "حالة 3")
تأكد_يساوي(ف("yellow banana purple eye radar the"), ["y", "r", "p", "e", "b"], "حالة 4")
تأكد_يساوي(ف("market star apple banana window silver dog dog"), ["w", "s", "s", "m", "d", "d", "b", "a"], "حالة 5")

# مثال 454507 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454507-words-nothe-stars-desc.apl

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
تأكد_يساوي(ف("tree yellow"), ["*yellow*", "*tree*"], "حالة 2")
تأكد_يساوي(ف("over quick window apple"), ["*window*", "*quick*", "*over*", "*apple*"], "حالة 3")
تأكد_يساوي(ف("apple code quick bridge banana"), ["*quick*", "*code*", "*bridge*", "*banana*", "*apple*"], "حالة 4")
تأكد_يساوي(ف("rocket window code eye quick stone kayak window code"), ["*window*", "*window*", "*stone*", "*rocket*", "*quick*", "*kayak*", "*eye*", "*code*", "*code*"], "حالة 5")

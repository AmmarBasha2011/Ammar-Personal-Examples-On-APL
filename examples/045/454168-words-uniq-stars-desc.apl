# مثال 454168 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454168-words-uniq-stars-desc.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف("*" + w + "*")
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("silver"), ["*silver*"], "حالة 2")
تأكد_يساوي(ف("over tree quick list"), ["*quick*", "*over*", "*list*"], "حالة 3")
تأكد_يساوي(ف("summer data quick tent lazy fox"), ["*quick*", "*lazy*", "*fox*"], "حالة 4")
تأكد_يساوي(ف("eye orange list the brown bridge stone list yellow"), ["*the*", "*stone*", "*orange*", "*list*", "*list*", "*brown*", "*bridge*"], "حالة 5")

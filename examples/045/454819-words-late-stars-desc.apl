# مثال 454819 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter late, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454819-words-late-stars-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("the"), ["*the*"], "حالة 2")
تأكد_يساوي(ف("moon river summer over"), ["*summer*", "*river*", "*over*", "*moon*"], "حالة 3")
تأكد_يساوي(ف("fox purple ocean radar list yellow planet orange"), ["*yellow*", "*radar*", "*purple*", "*planet*", "*orange*", "*ocean*"], "حالة 4")
تأكد_يساوي(ف("item night tent rocket river the winter"), ["*winter*", "*the*", "*tent*", "*rocket*", "*river*", "*night*"], "حالة 5")

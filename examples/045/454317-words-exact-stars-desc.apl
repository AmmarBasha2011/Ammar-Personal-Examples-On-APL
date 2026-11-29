# مثال 454317 — جملة: ناخد الكلمات اللي طولها 6 بالظبط، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter exact, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454317-words-exact-stars-desc.apl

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
    لو طول(w) == 6:
      r.أضف("*" + w + "*")
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tree"), [], "حالة 2")
تأكد_يساوي(ف("orange star quick eye"), ["*orange*"], "حالة 3")
تأكد_يساوي(ف("kayak purple radar list brown banana"), ["*purple*", "*banana*"], "حالة 4")
تأكد_يساوي(ف("rocket bridge the moon item winter item"), ["*winter*", "*rocket*", "*bridge*"], "حالة 5")

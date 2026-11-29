# مثال 717867 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter late, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717867-words-late-stars-desc.apl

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
تأكد_يساوي(ف("forest jumps the"), ["*the*"], "حالة 2")
تأكد_يساوي(ف("forest kayak eye over light ocean"), ["*over*", "*ocean*"], "حالة 3")
تأكد_يساوي(ف("bridge night kayak tree winter"), ["*winter*", "*tree*", "*night*"], "حالة 4")
تأكد_يساوي(ف("brown radar noon kayak star lazy summer fox"), ["*summer*", "*star*", "*radar*", "*noon*"], "حالة 5")

# مثال 191519 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191519-words-nothe-stars-desc.apl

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
تأكد_يساوي(ف("dog level"), ["*level*", "*dog*"], "حالة 2")
تأكد_يساوي(ف("winter over night cloud silver list"), ["*winter*", "*silver*", "*over*", "*night*", "*list*", "*cloud*"], "حالة 3")
تأكد_يساوي(ف("window orange noon moon light pencil summer pencil"), ["*window*", "*summer*", "*pencil*", "*pencil*", "*orange*", "*noon*", "*moon*", "*light*"], "حالة 4")
تأكد_يساوي(ف("loop item winter cloud rocket dog banana"), ["*winter*", "*rocket*", "*loop*", "*item*", "*dog*", "*cloud*", "*banana*"], "حالة 5")

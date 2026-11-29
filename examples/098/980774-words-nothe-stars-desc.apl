# مثال 980774 — جملة: ناخد الكلمات غير the، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980774-words-nothe-stars-desc.apl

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
تأكد_يساوي(ف("forest tent brown"), ["*tent*", "*forest*", "*brown*"], "حالة 2")
تأكد_يساوي(ف("noon banana fox loop silver ocean"), ["*silver*", "*ocean*", "*noon*", "*loop*", "*fox*", "*banana*"], "حالة 3")
تأكد_يساوي(ف("lazy silver over orange the list brown"), ["*silver*", "*over*", "*orange*", "*list*", "*lazy*", "*brown*"], "حالة 4")
تأكد_يساوي(ف("stone quick code star river window"), ["*window*", "*stone*", "*star*", "*river*", "*quick*", "*code*"], "حالة 5")

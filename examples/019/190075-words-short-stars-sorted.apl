# مثال 190075 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter short, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190075-words-short-stars-sorted.apl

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
    لو طول(w) < 5:
      r.أضف("*" + w + "*")
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("data"), ["*data*"], "حالة 2")
تأكد_يساوي(ف("river silver code tree tent"), ["*code*", "*tent*", "*tree*"], "حالة 3")
تأكد_يساوي(ف("orange light silver tent kayak over orange"), ["*over*", "*tent*"], "حالة 4")
تأكد_يساوي(ف("silver item yellow summer yellow item summer star"), ["*item*", "*item*", "*star*"], "حالة 5")

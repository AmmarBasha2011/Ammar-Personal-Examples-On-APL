# مثال 452914 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter long, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/452914-words-long-stars-sorted.apl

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
    لو طول(w) > 3:
      r.أضف("*" + w + "*")
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("tent item"), ["*item*", "*tent*"], "حالة 2")
تأكد_يساوي(ف("winter loop ocean item lazy"), ["*item*", "*lazy*", "*loop*", "*ocean*", "*winter*"], "حالة 3")
تأكد_يساوي(ف("window loop bridge planet quick pencil"), ["*bridge*", "*loop*", "*pencil*", "*planet*", "*quick*", "*window*"], "حالة 4")
تأكد_يساوي(ف("window cloud tent light loop window code item banana"), ["*banana*", "*cloud*", "*code*", "*item*", "*light*", "*loop*", "*tent*", "*window*", "*window*"], "حالة 5")

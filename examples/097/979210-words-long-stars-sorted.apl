# مثال 979210 — جملة: ناخد الكلمات الكلمات الأطول من 5 حروف، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter long, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979210-words-long-stars-sorted.apl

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
    لو طول(w) > 5:
      r.أضف("*" + w + "*")
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("orange market winter"), ["*market*", "*orange*", "*winter*"], "حالة 2")
تأكد_يساوي(ف("night pencil window forest forest banana"), ["*banana*", "*forest*", "*forest*", "*pencil*", "*window*"], "حالة 3")
تأكد_يساوي(ف("item dog bridge night moon list river orange"), ["*bridge*", "*orange*"], "حالة 4")
تأكد_يساوي(ف("light bridge winter quick noon rocket lazy rocket"), ["*bridge*", "*rocket*", "*rocket*", "*winter*"], "حالة 5")

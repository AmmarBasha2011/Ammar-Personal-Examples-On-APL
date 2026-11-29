# مثال 980082 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter early, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980082-words-early-stars-desc.apl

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
    لو w[0] < "m":
      r.أضف("*" + w + "*")
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("brown fox dog"), ["*fox*", "*dog*", "*brown*"], "حالة 2")
تأكد_يساوي(ف("radar dog orange star night brown"), ["*dog*", "*brown*"], "حالة 3")
تأكد_يساوي(ف("summer eye kayak quick pencil silver data loop"), ["*loop*", "*kayak*", "*eye*", "*data*"], "حالة 4")
تأكد_يساوي(ف("apple silver silver lazy the summer forest window"), ["*lazy*", "*forest*", "*apple*"], "حالة 5")

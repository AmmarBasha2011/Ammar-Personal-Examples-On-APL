# مثال 190833 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter early, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190833-words-early-stars-desc.apl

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
تأكد_يساوي(ف("market star rocket"), [], "حالة 2")
تأكد_يساوي(ف("level rocket data jumps data"), ["*level*", "*jumps*", "*data*", "*data*"], "حالة 3")
تأكد_يساوي(ف("code pencil level star star loop river"), ["*loop*", "*level*", "*code*"], "حالة 4")
تأكد_يساوي(ف("stone garden market bridge winter code"), ["*garden*", "*code*", "*bridge*"], "حالة 5")

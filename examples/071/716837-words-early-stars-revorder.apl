# مثال 716837 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter early, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716837-words-early-stars-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("radar"), [], "حالة 2")
تأكد_يساوي(ف("banana planet yellow tree star orange"), ["*banana*"], "حالة 3")
تأكد_يساوي(ف("night light code over noon data data moon"), ["*data*", "*data*", "*code*", "*light*"], "حالة 4")
تأكد_يساوي(ف("the planet forest quick market garden river data"), ["*data*", "*garden*", "*forest*"], "حالة 5")

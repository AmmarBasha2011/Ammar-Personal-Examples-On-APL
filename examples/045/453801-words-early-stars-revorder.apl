# مثال 453801 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter early, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453801-words-early-stars-revorder.apl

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
تأكد_يساوي(ف("cloud list"), ["*list*", "*cloud*"], "حالة 2")
تأكد_يساوي(ف("item fox forest item radar"), ["*item*", "*forest*", "*fox*", "*item*"], "حالة 3")
تأكد_يساوي(ف("eye night jumps tent rocket"), ["*jumps*", "*eye*"], "حالة 4")
تأكد_يساوي(ف("code loop stone river ocean summer river window silver"), ["*loop*", "*code*"], "حالة 5")

# مثال 190829 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter early, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/190829-words-early-stars-revorder.apl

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
تأكد_يساوي(ف("noon"), [], "حالة 2")
تأكد_يساوي(ف("garden loop eye kayak stone winter"), ["*kayak*", "*eye*", "*loop*", "*garden*"], "حالة 3")
تأكد_يساوي(ف("moon star level planet winter data lazy code"), ["*code*", "*lazy*", "*data*", "*level*"], "حالة 4")
تأكد_يساوي(ف("over brown level data quick apple star"), ["*apple*", "*data*", "*level*", "*brown*"], "حالة 5")

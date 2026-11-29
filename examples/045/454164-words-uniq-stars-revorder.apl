# مثال 454164 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter uniq, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454164-words-uniq-stars-revorder.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف("*" + w + "*")
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("item noon lazy"), ["*lazy*", "*item*"], "حالة 2")
تأكد_يساوي(ف("over summer noon forest planet"), ["*planet*", "*forest*", "*over*"], "حالة 3")
تأكد_يساوي(ف("stone quick river winter code"), ["*code*", "*winter*", "*quick*", "*stone*"], "حالة 4")
تأكد_يساوي(ف("river the brown data level light code over list"), ["*list*", "*over*", "*code*", "*light*", "*brown*", "*the*"], "حالة 5")

# مثال 453026 — جملة: ناخد الكلمات الكلمات الأقصر من 5 حروف، نطبّق الكلمة بين نجمتين، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter short, map stars, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453026-words-short-stars-revorder.apl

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
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("ocean ocean winter"), [], "حالة 2")
تأكد_يساوي(ف("fox data loop apple"), ["*loop*", "*data*", "*fox*"], "حالة 3")
تأكد_يساوي(ف("list orange star window fox item night"), ["*item*", "*fox*", "*star*", "*list*"], "حالة 4")
تأكد_يساوي(ف("summer garden summer banana yellow stone tent over"), ["*over*", "*tent*"], "حالة 5")

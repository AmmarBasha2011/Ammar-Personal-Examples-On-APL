# مثال 191197 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191197-words-uniq-stars-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("forest kayak rocket"), ["*rocket*", "*forest*"], "حالة 2")
تأكد_يساوي(ف("code yellow market code"), ["*market*", "*code*", "*code*"], "حالة 3")
تأكد_يساوي(ف("light list apple noon winter"), ["*winter*", "*list*", "*light*"], "حالة 4")
تأكد_يساوي(ف("apple level night window the night bridge"), ["*the*", "*night*", "*night*", "*bridge*"], "حالة 5")

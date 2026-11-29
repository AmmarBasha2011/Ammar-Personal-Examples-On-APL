# مثال 455001 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/455001-words-manyv-stars-sorted.apl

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
    لو طول([c لكل c في w لو c في "aeiou"]) > 1:
      r.أضف("*" + w + "*")
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("apple"), ["*apple*"], "حالة 2")
تأكد_يساوي(ف("forest star purple over fox"), ["*forest*", "*over*", "*purple*"], "حالة 3")
تأكد_يساوي(ف("data dog river eye yellow list forest"), ["*data*", "*eye*", "*forest*", "*river*", "*yellow*"], "حالة 4")
تأكد_يساوي(ف("cloud radar yellow kayak noon market"), ["*cloud*", "*kayak*", "*market*", "*noon*", "*radar*", "*yellow*"], "حالة 5")

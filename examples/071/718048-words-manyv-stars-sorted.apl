# مثال 718048 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map stars, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/718048-words-manyv-stars-sorted.apl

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
تأكد_يساوي(ف("over brown moon item code"), ["*code*", "*item*", "*moon*", "*over*"], "حالة 3")
تأكد_يساوي(ف("tree silver apple cloud river summer bridge summer"), ["*apple*", "*bridge*", "*cloud*", "*river*", "*silver*", "*summer*", "*summer*", "*tree*"], "حالة 4")
تأكد_يساوي(ف("brown garden data list yellow bridge"), ["*bridge*", "*data*", "*garden*", "*yellow*"], "حالة 5")

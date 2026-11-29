# مثال 455008 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/455008-words-manyv-stars-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("fox"), [], "حالة 2")
تأكد_يساوي(ف("window quick orange brown item night"), ["*window*", "*quick*", "*orange*", "*item*"], "حالة 3")
تأكد_يساوي(ف("tent eye bridge data garden orange light item"), ["*orange*", "*item*", "*garden*", "*eye*", "*data*", "*bridge*"], "حالة 4")
تأكد_يساوي(ف("yellow rocket list lazy light summer"), ["*yellow*", "*summer*", "*rocket*"], "حالة 5")

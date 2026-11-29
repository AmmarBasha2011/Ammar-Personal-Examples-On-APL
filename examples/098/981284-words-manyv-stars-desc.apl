# مثال 981284 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/981284-words-manyv-stars-desc.apl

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
تأكد_يساوي(ف("night"), [], "حالة 2")
تأكد_يساوي(ف("data apple data winter eye"), ["*winter*", "*eye*", "*data*", "*data*", "*apple*"], "حالة 3")
تأكد_يساوي(ف("the brown planet star banana"), ["*planet*", "*banana*"], "حالة 4")
تأكد_يساوي(ف("window planet garden level bridge forest level"), ["*window*", "*planet*", "*level*", "*level*", "*garden*", "*forest*", "*bridge*"], "حالة 5")

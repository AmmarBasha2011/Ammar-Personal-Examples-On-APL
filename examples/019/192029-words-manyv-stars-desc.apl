# مثال 192029 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الكلمة بين نجمتين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map stars, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/192029-words-manyv-stars-desc.apl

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
تأكد_يساوي(ف("forest level"), ["*level*", "*forest*"], "حالة 2")
تأكد_يساوي(ف("garden lazy apple orange over"), ["*over*", "*orange*", "*garden*", "*apple*"], "حالة 3")
تأكد_يساوي(ف("river fox tent purple apple"), ["*river*", "*purple*", "*apple*"], "حالة 4")
تأكد_يساوي(ف("summer silver winter river forest tree winter"), ["*winter*", "*winter*", "*tree*", "*summer*", "*silver*", "*river*", "*forest*"], "حالة 5")

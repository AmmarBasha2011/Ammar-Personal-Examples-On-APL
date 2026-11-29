# مثال 454913 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرفين، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map two, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454913-words-manyv-two-desc.apl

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
      r.أضف(w[:2])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("fox kayak planet"), ["pl", "ka"], "حالة 2")
تأكد_يساوي(ف("star market yellow garden"), ["ye", "ma", "ga"], "حالة 3")
تأكد_يساوي(ف("quick purple night stone ocean apple"), ["st", "qu", "pu", "oc", "ap"], "حالة 4")
تأكد_يساوي(ف("loop market eye bridge star stone code dog"), ["st", "ma", "lo", "ey", "co", "br"], "حالة 5")

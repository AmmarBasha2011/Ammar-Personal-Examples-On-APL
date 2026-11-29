# مثال 717935 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map first, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717935-words-manyv-first-desc.apl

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
      r.أضف(w[0])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("winter garden the"), ["w", "g"], "حالة 2")
تأكد_يساوي(ف("garden ocean market banana garden"), ["o", "m", "g", "g", "b"], "حالة 3")
تأكد_يساوي(ف("winter over river lazy star forest star"), ["w", "r", "o", "f"], "حالة 4")
تأكد_يساوي(ف("market yellow radar banana yellow rocket"), ["y", "y", "r", "r", "m", "b"], "حالة 5")

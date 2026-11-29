# مثال 191908 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق أول حرف، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map first, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191908-words-manyv-first-desc.apl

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
تأكد_يساوي(ف("garden brown ocean"), ["o", "g"], "حالة 2")
تأكد_يساوي(ف("lazy over purple radar silver"), ["s", "r", "p", "o"], "حالة 3")
تأكد_يساوي(ف("noon pencil quick moon tent tent market noon"), ["q", "p", "n", "n", "m", "m"], "حالة 4")
تأكد_يساوي(ف("loop market noon ocean bridge star brown over"), ["o", "o", "n", "m", "l", "b"], "حالة 5")

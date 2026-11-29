# مثال 454847 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454847-words-manyv-cap-desc.apl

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
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("data"), ["Data"], "حالة 2")
تأكد_يساوي(ف("river loop data the"), ["River", "Loop", "Data"], "حالة 3")
تأكد_يساوي(ف("river loop market rocket purple over"), ["Rocket", "River", "Purple", "Over", "Market", "Loop"], "حالة 4")
تأكد_يساوي(ف("garden item level planet summer yellow light jumps"), ["Yellow", "Summer", "Planet", "Level", "Item", "Garden"], "حالة 5")

# مثال 717895 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter manyv, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717895-words-manyv-cap-desc.apl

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
تأكد_يساوي(ف("tent silver forest"), ["Silver", "Forest"], "حالة 2")
تأكد_يساوي(ف("dog lazy apple lazy winter data"), ["Winter", "Data", "Apple"], "حالة 3")
تأكد_يساوي(ف("data garden planet tree tree orange jumps eye"), ["Tree", "Tree", "Planet", "Orange", "Garden", "Eye", "Data"], "حالة 4")
تأكد_يساوي(ف("level kayak summer loop rocket purple tent garden"), ["Summer", "Rocket", "Purple", "Loop", "Level", "Kayak", "Garden"], "حالة 5")

# مثال 717888 — جملة: ناخد الكلمات اللي فيها أكتر من حرف متحرك، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter manyv, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717888-words-manyv-cap-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow cloud tent"), ["Cloud", "Yellow"], "حالة 2")
تأكد_يساوي(ف("stone radar eye rocket"), ["Eye", "Radar", "Rocket", "Stone"], "حالة 3")
تأكد_يساوي(ف("moon fox apple summer orange level tree"), ["Apple", "Level", "Moon", "Orange", "Summer", "Tree"], "حالة 4")
تأكد_يساوي(ف("lazy star planet moon code rocket level brown kayak"), ["Code", "Kayak", "Level", "Moon", "Planet", "Rocket"], "حالة 5")

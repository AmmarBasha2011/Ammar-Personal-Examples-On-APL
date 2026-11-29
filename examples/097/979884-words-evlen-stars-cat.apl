# مثال 979884 — جملة: ناخد الكلمات طولها زوجي، نطبّق الكلمة بين نجمتين، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter evlen, map stars, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979884-words-evlen-stars-cat.apl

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
    لو طول(w) % 2 == 0:
      r.أضف("*" + w + "*")
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("cloud tree river"), "*tree*", "حالة 2")
تأكد_يساوي(ف("brown tent forest item eye"), "*tent**forest**item*", "حالة 3")
تأكد_يساوي(ف("river yellow forest dog purple planet forest tree"), "*yellow**forest**purple**planet**forest**tree*", "حالة 4")
تأكد_يساوي(ف("moon silver kayak star noon planet moon"), "*moon**silver**star**noon**planet**moon*", "حالة 5")

# مثال 716858 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق الحرف الأول كبير، ونطلع الدمج من غير مسافة (نسخة بقيم مختلفة)
# words filter hasa, map cap, reduce cat
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716858-words-hasa-cap-cat.apl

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
    لو "a" في w:
      r.أضف(w[0].علوي() + w[1:])
  ارجع "".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("item"), "", "حالة 2")
تأكد_يساوي(ف("garden forest yellow yellow"), "Garden", "حالة 3")
تأكد_يساوي(ف("item over summer fox ocean stone orange quick"), "OceanOrange", "حالة 4")
تأكد_يساوي(ف("brown planet apple noon yellow list star purple"), "PlanetAppleStar", "حالة 5")

# مثال 717701 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الحرف الأول كبير، ونطلع عكس الترتيب (نسخة بقيم مختلفة)
# words filter late, map cap, reduce revorder
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717701-words-late-cap-revorder.apl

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
    لو w[0] >= "m":
      r.أضف(w[0].علوي() + w[1:])
  ارجع r[::-1]
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("noon list"), ["Noon"], "حالة 2")
تأكد_يساوي(ف("level light data tent"), ["Tent"], "حالة 3")
تأكد_يساوي(ف("planet level fox night radar eye cloud planet"), ["Planet", "Radar", "Night", "Planet"], "حالة 4")
تأكد_يساوي(ف("the loop light eye rocket stone star rocket"), ["Rocket", "Star", "Stone", "Rocket", "The"], "حالة 5")

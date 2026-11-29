# مثال 717705 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter late, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717705-words-late-cap-desc.apl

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
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("yellow cloud planet"), ["Yellow", "Planet"], "حالة 2")
تأكد_يساوي(ف("ocean kayak garden night"), ["Ocean", "Night"], "حالة 3")
تأكد_يساوي(ف("banana silver window tree noon code"), ["Window", "Tree", "Silver", "Noon"], "حالة 4")
تأكد_يساوي(ف("noon tree radar lazy night moon"), ["Tree", "Radar", "Noon", "Night", "Moon"], "حالة 5")

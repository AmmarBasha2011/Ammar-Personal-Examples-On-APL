# مثال 454660 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter late, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454660-words-late-cap-desc.apl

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
تأكد_يساوي(ف("eye fox kayak"), [], "حالة 2")
تأكد_يساوي(ف("star stone level river"), ["Stone", "Star", "River"], "حالة 3")
تأكد_يساوي(ف("over dog item night light rocket"), ["Rocket", "Over", "Night"], "حالة 4")
تأكد_يساوي(ف("summer lazy silver silver fox noon dog noon"), ["Summer", "Silver", "Silver", "Noon", "Noon"], "حالة 5")

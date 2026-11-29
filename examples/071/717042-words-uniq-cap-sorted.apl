# مثال 717042 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter uniq, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717042-words-uniq-cap-sorted.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("winter pencil"), ["Pencil", "Winter"], "حالة 2")
تأكد_يساوي(ف("loop cloud yellow purple rocket"), ["Cloud", "Rocket"], "حالة 3")
تأكد_يساوي(ف("stone kayak kayak purple eye"), ["Stone"], "حالة 4")
تأكد_يساوي(ف("code brown stone river the kayak the"), ["Brown", "Code", "Stone", "The", "The"], "حالة 5")

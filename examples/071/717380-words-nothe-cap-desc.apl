# مثال 717380 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/717380-words-nothe-cap-desc.apl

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
    لو w != "the":
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("moon"), ["Moon"], "حالة 2")
تأكد_يساوي(ف("orange lazy the fox banana"), ["Orange", "Lazy", "Fox", "Banana"], "حالة 3")
تأكد_يساوي(ف("moon code rocket loop cloud"), ["Rocket", "Moon", "Loop", "Code", "Cloud"], "حالة 4")
تأكد_يساوي(ف("purple code noon market kayak star"), ["Star", "Purple", "Noon", "Market", "Kayak", "Code"], "حالة 5")

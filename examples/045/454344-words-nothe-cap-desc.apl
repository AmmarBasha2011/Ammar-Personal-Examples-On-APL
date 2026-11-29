# مثال 454344 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/454344-words-nothe-cap-desc.apl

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
تأكد_يساوي(ف("star purple"), ["Star", "Purple"], "حالة 2")
تأكد_يساوي(ف("loop planet fox cloud"), ["Planet", "Loop", "Fox", "Cloud"], "حالة 3")
تأكد_يساوي(ف("yellow night moon the light radar pencil"), ["Yellow", "Radar", "Pencil", "Night", "Moon", "Light"], "حالة 4")
تأكد_يساوي(ف("ocean loop purple lazy silver rocket rocket purple silver"), ["Silver", "Silver", "Rocket", "Rocket", "Purple", "Purple", "Ocean", "Loop", "Lazy"], "حالة 5")

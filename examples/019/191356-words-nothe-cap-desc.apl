# مثال 191356 — جملة: ناخد الكلمات غير the، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter nothe, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191356-words-nothe-cap-desc.apl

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
تأكد_يساوي(ف("moon radar jumps"), ["Radar", "Moon", "Jumps"], "حالة 2")
تأكد_يساوي(ف("over fox star rocket tree banana"), ["Tree", "Star", "Rocket", "Over", "Fox", "Banana"], "حالة 3")
تأكد_يساوي(ف("jumps window river yellow radar radar stone"), ["Yellow", "Window", "Stone", "River", "Radar", "Radar", "Jumps"], "حالة 4")
تأكد_يساوي(ف("apple tent noon light kayak tent summer"), ["Tent", "Tent", "Summer", "Noon", "Light", "Kayak", "Apple"], "حالة 5")

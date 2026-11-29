# مثال 716385 — جملة: ناخد الكلمات المتماثلة، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter pal, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/716385-words-pal-cap-sorted.apl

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
    لو w == w[::-1]:
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("light radar item"), ["Radar"], "حالة 2")
تأكد_يساوي(ف("jumps orange tent kayak list"), ["Kayak"], "حالة 3")
تأكد_يساوي(ف("item garden code cloud radar noon light"), ["Noon", "Radar"], "حالة 4")
تأكد_يساوي(ف("kayak radar radar garden night tree jumps market"), ["Kayak", "Radar", "Radar"], "حالة 5")

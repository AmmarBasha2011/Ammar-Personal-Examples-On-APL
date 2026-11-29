# مثال 191671 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي (نسخة بقيم مختلفة)
# words filter late, map cap, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191671-words-late-cap-sorted.apl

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
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("noon tent tent"), ["Noon", "Tent", "Tent"], "حالة 2")
تأكد_يساوي(ف("moon silver fox winter purple brown"), ["Moon", "Purple", "Silver", "Winter"], "حالة 3")
تأكد_يساوي(ف("over banana winter quick winter orange"), ["Orange", "Over", "Quick", "Winter", "Winter"], "حالة 4")
تأكد_يساوي(ف("silver dog orange star banana garden"), ["Orange", "Silver", "Star"], "حالة 5")

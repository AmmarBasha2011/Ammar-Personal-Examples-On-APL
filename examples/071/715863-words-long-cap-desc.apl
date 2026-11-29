# مثال 715863 — جملة: ناخد الكلمات الكلمات الأطول من 3 حروف، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter long, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/071/715863-words-long-cap-desc.apl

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
    لو طول(w) > 3:
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("fox noon"), ["Noon"], "حالة 2")
تأكد_يساوي(ف("item list lazy jumps list light"), ["List", "List", "Light", "Lazy", "Jumps", "Item"], "حالة 3")
تأكد_يساوي(ف("purple radar tent quick over tent"), ["Tent", "Tent", "Radar", "Quick", "Purple", "Over"], "حالة 4")
تأكد_يساوي(ف("eye apple garden noon code rocket"), ["Rocket", "Noon", "Garden", "Code", "Apple"], "حالة 5")

# مثال 979922 — جملة: ناخد الكلمات اللي تبدأ قبل m، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter early, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979922-words-early-cap-desc.apl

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
    لو w[0] < "m":
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("moon window eye"), ["Eye"], "حالة 2")
تأكد_يساوي(ف("ocean ocean noon apple"), ["Apple"], "حالة 3")
تأكد_يساوي(ف("level cloud dog dog code window"), ["Level", "Dog", "Dog", "Code", "Cloud"], "حالة 4")
تأكد_يساوي(ف("yellow fox list pencil list yellow banana window"), ["List", "List", "Fox", "Banana"], "حالة 5")

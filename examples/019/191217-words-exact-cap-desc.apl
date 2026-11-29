# مثال 191217 — جملة: ناخد الكلمات اللي طولها 4 بالظبط، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter exact, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/019/191217-words-exact-cap-desc.apl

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
    لو طول(w) == 4:
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("planet moon"), ["Moon"], "حالة 2")
تأكد_يساوي(ف("market level night data lazy"), ["Lazy", "Data"], "حالة 3")
تأكد_يساوي(ف("stone level summer night the ocean level the"), [], "حالة 4")
تأكد_يساوي(ف("night fox banana river the ocean pencil window loop"), ["Loop"], "حالة 5")

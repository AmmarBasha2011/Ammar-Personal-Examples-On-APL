# مثال 979733 — جملة: ناخد الكلمات طولها زوجي، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/097/979733-words-evlen-cap-desc.apl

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
    لو طول(w) % 2 == 0:
      r.أضف(w[0].علوي() + w[1:])
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("loop"), ["Loop"], "حالة 2")
تأكد_يساوي(ف("river dog yellow rocket garden pencil"), ["Yellow", "Rocket", "Pencil", "Garden"], "حالة 3")
تأكد_يساوي(ف("silver bridge tent data code"), ["Tent", "Silver", "Data", "Code", "Bridge"], "حالة 4")
تأكد_يساوي(ف("data brown light rocket yellow light night pencil"), ["Yellow", "Rocket", "Pencil", "Data"], "حالة 5")

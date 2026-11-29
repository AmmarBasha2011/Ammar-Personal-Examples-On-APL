# مثال 453453 — جملة: ناخد الكلمات طولها زوجي، نطبّق الحرف الأول كبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter evlen, map cap, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453453-words-evlen-cap-desc.apl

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
تأكد_يساوي(ف("cloud fox"), [], "حالة 2")
تأكد_يساوي(ف("apple jumps window winter"), ["Winter", "Window"], "حالة 3")
تأكد_يساوي(ف("fox loop loop eye quick"), ["Loop", "Loop"], "حالة 4")
تأكد_يساوي(ف("the winter banana dog tent over quick tent item"), ["Winter", "Tent", "Tent", "Over", "Item", "Banana"], "حالة 5")

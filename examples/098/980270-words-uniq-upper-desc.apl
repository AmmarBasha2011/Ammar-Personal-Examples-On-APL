# مثال 980270 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/098/980270-words-uniq-upper-desc.apl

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
    لو طول(set(w)) == طول(w):
      r.أضف(w.علوي())
  ارجع sorted(r, reverse=صواب)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("stone purple ocean"), ["STONE", "OCEAN"], "حالة 2")
تأكد_يساوي(ف("forest dog loop eye rocket window"), ["ROCKET", "FOREST", "DOG"], "حالة 3")
تأكد_يساوي(ف("dog tent stone bridge banana yellow"), ["STONE", "DOG", "BRIDGE"], "حالة 4")
تأكد_يساوي(ف("night lazy apple lazy level data eye apple"), ["NIGHT", "LAZY", "LAZY"], "حالة 5")

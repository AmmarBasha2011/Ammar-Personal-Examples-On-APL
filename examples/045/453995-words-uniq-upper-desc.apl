# مثال 453995 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق التحويل لكبير، ونطلع الترتيب الأبجدي العكسي (نسخة بقيم مختلفة)
# words filter uniq, map upper, reduce desc
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/045/453995-words-uniq-upper-desc.apl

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
تأكد_يساوي(ف("ocean"), ["OCEAN"], "حالة 2")
تأكد_يساوي(ف("ocean bridge banana bridge"), ["OCEAN", "BRIDGE", "BRIDGE"], "حالة 3")
تأكد_يساوي(ف("eye pencil brown brown noon"), ["PENCIL", "BROWN", "BROWN"], "حالة 4")
تأكد_يساوي(ف("code orange summer light planet dog lazy"), ["PLANET", "ORANGE", "LIGHT", "LAZY", "DOG", "CODE"], "حالة 5")
